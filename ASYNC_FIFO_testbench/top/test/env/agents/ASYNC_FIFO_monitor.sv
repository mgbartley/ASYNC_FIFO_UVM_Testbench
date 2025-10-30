import uvm_pkg::*;
`include "uvm_macros.svh"
import ASYNC_FIFO_pkg::*;
class ASYNC_FIFO_monitor extends uvm_monitor;
    `uvm_component_utils(ASYNC_FIFO_monitor)
    uvm_analysis_port#(ASYNC_FIFO_seq_item) analysis_port;
    virtual FIFO_interface myvinf;
    ASYNC_FIFO_seq_item collect_port;

    // Constructor
    function new(string name = "ASYNC_FIFO_monitor", uvm_component parent);
        super.new(name, parent);
        analysis_port = new("analysis_port", this);
    endfunction

    // Build phase
    virtual function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        if (!uvm_config_db#(virtual FIFO_interface)::get(this, "", "myvinf", myvinf))
            `uvm_fatal("NO myvinf ", "Virtual interface not found");
        collect_port = ASYNC_FIFO_seq_item::type_id::create("collect_port", this);
    endfunction

    // Run phase
    virtual task run_phase(uvm_phase phase);
        forever begin
            @(posedge myvinf.wclk);
                collect_port.wr_rd = myvinf.wr_rd;
                collect_port.data_in = myvinf.data_in;
            @(posedge myvinf.rclk);
                collect_port.wr_rd = myvinf.wr_rd;
                collect_port.data_out = myvinf.data_out;
                collect_port.fifo_full = myvinf.fifo_full;
                collect_port.fifo_empty = myvinf.fifo_empty;
                analysis_port.write(collect_port);
        end
    endtask
endclass