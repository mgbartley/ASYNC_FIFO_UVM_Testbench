import uvm_pkg::*;
`include "uvm_macros.svh"
import ASYNC_FIFO_pkg::*;

class ASYNC_FIFO_test extends uvm_test;
    `uvm_component_utils(ASYNC_FIFO_test)
    ASYNC_FIFO_env env_h;

    ASYNC_FIFO_write_sequence wsqn;
    ASYNC_FIFO_read_sequence rsqn;
    
    // Constructor to initialize the test
    function new(string name = "ASYNC_FIFO_test", uvm_component parent);
        super.new(name, parent);
    endfunction

        virtual function void build_phase(uvm_phase phase);
            super.build_phase(phase);
            env_h = ASYNC_FIFO_env::type_id::create("env_h",this);
            if (env_h == null) begin
                `uvm_fatal("BUILD_ERROR", "Failed to create ASYNC_FIFO_env")
            end
            wsqn = ASYNC_FIFO_write_sequence::type_id::create("wsqn", this);
        rsqn = ASYNC_FIFO_read_sequence::type_id::create("rsqn", this);
    

    endfunction
        
    virtual task run_phase(uvm_phase phase);

        phase.raise_objection(this);
    
        wsqn.start(env_h.ag_active.sqncr);
        rsqn.start(env_h.ag_active.sqncr);
        
        phase.drop_objection(this);
        endtask
endclass