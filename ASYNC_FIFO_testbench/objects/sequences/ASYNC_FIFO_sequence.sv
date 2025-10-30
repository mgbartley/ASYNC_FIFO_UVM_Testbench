import uvm_pkg::*;
`include "uvm_macros.svh"
import ASYNC_FIFO_pkg::*;

class ASYNC_FIFO_write_sequence extends uvm_sequence#(ASYNC_FIFO_seq_item);
    `uvm_object_utils(ASYNC_FIFO_write_sequence)
    ASYNC_FIFO_seq_item req;

    function new(string name = "ASYNC_FIFO_write_sequence");
        super.new(name);
    endfunction

    virtual task body();
    repeat(10)
        begin
            `uvm_do_with(req, { req.wr_rd == 1'b1; });
        end
    endtask
endclass

import uvm_pkg::*;
`include "uvm_macros.svh"
import ASYNC_FIFO_pkg::*;

class ASYNC_FIFO_read_sequence extends uvm_sequence#(ASYNC_FIFO_seq_item);
    `uvm_object_utils(ASYNC_FIFO_read_sequence)
    ASYNC_FIFO_seq_item req;

    function new(string name = "ASYNC_FIFO_read_sequence");
        super.new(name);
    endfunction

    virtual task body();
    repeat(10)
        begin
            req=ASYNC_FIFO_seq_item::type_id::create("req");
            `uvm_do_with(req,{ req.wr_rd == 1'b0; });
        end
    endtask
endclass