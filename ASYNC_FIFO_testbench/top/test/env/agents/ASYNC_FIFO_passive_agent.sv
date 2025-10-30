import uvm_pkg::*;
`include "uvm_macros.svh"
import ASYNC_FIFO_pkg::*;

class ASYNC_FIFO_passive_agent extends uvm_agent;
    ASYNC_FIFO_monitor mon;

    `uvm_component_utils(ASYNC_FIFO_passive_agent)

    function new(string name="ASYNC_FIFO_passive_agent",uvm_component parent);
        super.new(name, parent);
    endfunction

    virtual function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        if(get_is_active() == UVM_PASSIVE) begin
            mon = ASYNC_FIFO_monitor::type_id::create("mon",this);
        end
    endfunction

endclass
