import uvm_pkg::*;
`include "uvm_macros.svh"
import ASYNC_FIFO_pkg::*;

`uvm_analysis_imp_decl(_exp_data)  	// Declare analysis imp for expected data
`uvm_analysis_imp_decl(_act_data)  	// Declare analysis imp for actual data

class ASYNC_FIFO_scoreboard extends uvm_scoreboard;

 // UVM Factory registration for the scoreboard
  `uvm_component_utils(ASYNC_FIFO_scoreboard)


  // Analysis implementation ports for expected and actual data
  uvm_analysis_imp_exp_data #(ASYNC_FIFO_seq_item, ASYNC_FIFO_scoreboard) ap_exp_data_export;
  uvm_analysis_imp_act_data #(ASYNC_FIFO_seq_item, ASYNC_FIFO_scoreboard) ap_act_data_export;

  // Queue to store expected data
  bit [7:0] exp_que[$];

  // Queue to store actual data transactions
  ASYNC_FIFO_seq_item act_que[$];

  // Constructor for the scoreboard
  function new(string name, uvm_component parent);
    super.new(name, parent);

    // Initialize the analysis implementation ports
    ap_exp_data_export = new("ap_exp_data_export", this);
    ap_act_data_export = new("ap_act_data_export", this);
  endfunction

  // Build phase function
  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
  endfunction

  // Function to write expected data into the memory
  function write_exp_data(input ASYNC_FIFO_seq_item tr);
    if (tr.wr_rd) begin
      if (!tr.fifo_full) begin exp_que.push_back(tr.data_in);
    end else begin
      `uvm_info(get_type_name(),"Ignores write to full",UVM_LOW);
    end
  end

  endfunction

  // Function to write actual data into the queue
  function void write_act_data(input ASYNC_FIFO_seq_item tr);
    if (tr.wr_rd == 0) begin
      if (!tr.fifo_empty) begin
      // Push actual data transaction into the queue
      act_que.push_back(tr);
      end
    end
  endfunction

  // Function to check the actual data against the expected data
  function int check_act_data();
    ASYNC_FIFO_seq_item act_tr;
    bit [7:0] exp_tr;

    // Pop the first actual transaction from the queue
    act_tr = act_que.pop_front();
    exp_tr = exp_que.pop_front();

    // Compare the actual data with the expected data
    if (act_tr.data_out == exp_tr) begin
      // Log pass message if the data matches
      return 1;  // Pass
    end else begin
      // Log fail message if the data does not match
      return 0;  // Fail
    end
  endfunction

  // Virtual task for the run phase of the scoreboard
  virtual task run_phase(uvm_phase phase);
    int result;
    forever begin
      // Wait until there is data in the actual queue
      wait (act_que.size() > 0);

      // Check the actual data against the expected data
      result = check_act_data();

      // Log the result based on the comparison
      if (result == 1) begin
        `uvm_info(get_type_name(), $sformatf("MATCHED"), UVM_LOW)
      end else begin
        `uvm_error(get_type_name(), $sformatf("MISMATCH at time %0t", $time))
      end
    end
  endtask

endclass
