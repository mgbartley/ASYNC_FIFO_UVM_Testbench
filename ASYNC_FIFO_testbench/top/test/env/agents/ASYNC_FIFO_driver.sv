import uvm_pkg::*;
`include "uvm_macros.svh"
import ASYNC_FIFO_pkg::*;

class ASYNC_FIFO_driver extends uvm_driver#(ASYNC_FIFO_seq_item);
    `uvm_component_utils(ASYNC_FIFO_driver)
    ASYNC_FIFO_seq_item req;
    virtual FIFO_interface myvinf;

    // Constructor
   function new(string name = "ASYNC_FIFO_driver", uvm_component parent);
        super.new(name, parent);
    endfunction

    // Build phase
    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        if (!uvm_config_db#(virtual FIFO_interface)::get(this, "", "myvinf", myvinf))
            `uvm_fatal("NO myvinf ", "Virtual interface not found");
    endfunction

    // Run phase
    task run_phase(uvm_phase phase);
        forever begin
            // Get the next transaction item from the sequencer
            seq_item_port.get_next_item(req);
            // Call the drive task to execute the transaction
            drive();
            // Indicate that the item has been processed
            seq_item_port.item_done();
            // If no more sequence items, exit the loop
            if (req == null) begin
                `uvm_info( "ASYNC_FIFO_driver", "No more transactions, ending driver task", UVM_LOW);
                break; // Exit the forever loop when there are no more items
            end
        end
    endtask

    // Drive task
    task drive();
        begin
        if (req.wr_rd) begin
            @(posedge myvinf.wclk);
            myvinf.wr_rd <= req.wr_rd;
            myvinf.data_in <= req.data_in;
        end
        else if (!req.wr_rd) begin
            @(posedge myvinf.rclk);
            myvinf.wr_rd <= req.wr_rd;
            req.data_out = myvinf.data_out;
        end
        end
    endtask
endclass