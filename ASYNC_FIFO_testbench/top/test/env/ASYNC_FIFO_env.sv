import uvm_pkg::*;
`include "uvm_macros.svh"
import ASYNC_FIFO_pkg::*;

class ASYNC_FIFO_env extends uvm_env;

    // UVM Factory registration for the environment class
    `uvm_component_utils(ASYNC_FIFO_env)
    
    
    // Constructor for the environment
    function new(string name = "ASYNC_FIFO_env", uvm_component parent);
        super.new(name, parent);
    endfunction
    
    ASYNC_FIFO_active_agent ag_active;
    ASYNC_FIFO_scoreboard scb;
    ASYNC_FIFO_passive_agent ag_passive;

    virtual function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        scb = ASYNC_FIFO_scoreboard::type_id::create("scb", this);
        ag_active = ASYNC_FIFO_active_agent::type_id::create("ag_active", this);
        ag_passive = ASYNC_FIFO_passive_agent::type_id::create("ag_passive", this);

        // Setting the agents' activity mode
        uvm_config_db#(int)::set(this, "ag_passive", "is_active", UVM_PASSIVE);
        uvm_config_db#(int)::set(this, "ag_active", "is_active", UVM_ACTIVE);
    endfunction

    virtual function void connect_phase(uvm_phase phase);
        ag_active.mon.analysis_port.connect(scb.ap_exp_data_export);
        ag_active.mon.analysis_port.connect(scb.ap_act_data_export);
    endfunction

endclass
