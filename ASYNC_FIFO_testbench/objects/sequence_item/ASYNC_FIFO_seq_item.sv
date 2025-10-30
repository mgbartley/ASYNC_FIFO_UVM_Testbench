import uvm_pkg::*;
`include "uvm_macros.svh"
import ASYNC_FIFO_pkg::*;

class ASYNC_FIFO_seq_item extends uvm_sequence_item;



    // Randomized transaction control signals
    rand bit [7:0] data_in;
    rand bit  wr_rd;
    bit [7:0] data_out;
    bit  fifo_full;
    bit  fifo_empty;






    // UVM macros for registration and field control
    `uvm_object_utils_begin(ASYNC_FIFO_seq_item)

     `uvm_field_int(data_in, UVM_DEC)
     `uvm_field_int(wr_rd, UVM_DEC)
     `uvm_field_int(data_out, UVM_DEC)
     `uvm_field_int(fifo_full, UVM_DEC)
     `uvm_field_int(fifo_empty, UVM_DEC)
    `uvm_object_utils_end

    // Constructor to initialize the sequence item
    function new(string name = "ASYNC_FIFO_seq_item");
        super.new(name);
    endfunction






endclass
