import uvm_pkg::*;
`include "uvm_macros.svh"
import ASYNC_FIFO_pkg::*;

class ASYNC_FIFO_sequencer extends uvm_sequencer#(ASYNC_FIFO_seq_item);
 `uvm_component_utils(ASYNC_FIFO_sequencer)

 function new(string name="ASYNC_FIFO_sequencer",uvm_component parent);
    super.new(name,parent);
 endfunction
  
endclass