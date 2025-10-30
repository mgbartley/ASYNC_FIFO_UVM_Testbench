import uvm_pkg::*;
`include "uvm_macros.svh"
import ASYNC_FIFO_pkg::*;

class ASYNC_FIFO_active_agent extends uvm_agent;
    
    ASYNC_FIFO_sequencer sqncr;
    ASYNC_FIFO_driver driv;
    ASYNC_FIFO_monitor mon;

    `uvm_component_utils(ASYNC_FIFO_active_agent)

    function new(string name="ASYNC_FIFO_active_agent",uvm_component parent);
        super.new(name,parent);
    endfunction

    virtual function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        mon = ASYNC_FIFO_monitor::type_id::create("mon",this);

        if (get_is_active() == UVM_ACTIVE) begin
            sqncr = ASYNC_FIFO_sequencer::type_id::create("sqncr",this);
            driv = ASYNC_FIFO_driver::type_id::create("driv",this);
        end
    endfunction

    virtual function void connect_phase(uvm_phase phase);
    super.connect_phase(phase);
        if (get_is_active() == UVM_ACTIVE) begin
            driv.seq_item_port.connect(sqncr.seq_item_export);
        end
    endfunction

endclass
