`include "/home/salby/Myshare/Myshare/Alpinum_Consulting/Inputs/fifo/implementation/design.sv"

import uvm_pkg::*;
`include "/home/salby/Myshare/Myshare/Alpinum_Consulting/Inputs/fifo/interface.sv"
`include "uvm_macros.svh"
`include "ASYNC_FIFO_pkg.sv"

module ASYNC_FIFO_top;
import ASYNC_FIFO_pkg::*;

bit wclk;
bit rclk;
bit reset;



// Instantiate the interface class
FIFO_interface myvinf (wclk, rclk, reset);


ASYNC_FIFO DUT (
    .wr_rd(myvinf.wr_rd), .wclk(myvinf.wclk), .rclk(myvinf.rclk), .reset(myvinf.reset), .data_in(myvinf.data_in), .data_out(myvinf.data_out), .fifo_full(myvinf.fifo_full), .fifo_empty(myvinf.fifo_empty)
);

initial begin
    rclk = 1'b1;
wclk = 1'b0;
    initial_function();
    initial_task();
end

always #5 rclk = ~rclk;
always #5 wclk = ~wclk;

initial
    begin
        reset = 1'b1;
        #10 reset = 1'b0;
        #500 $finish;
    end


task initial_task();
    fork
    run_test("ASYNC_FIFO_test");
    join
endtask

    function void memory_read();
        $readmemh("/home/salby/Myshare/Myshare/Alpinum_Consulting/Outputs/ASYNC_FIFO_testbench/memory_init.txt", DUT.fifo_mem, 0, 15);
        for (int k = 0; k < 16; k = k + 1) begin
            `uvm_info("MEMORY_CONTENT", $sformatf("%0h: %h", k, DUT.fifo_mem[k]), UVM_MEDIUM);
        end
    endfunction
    
function void initial_function();
    memory_read();
        uvm_config_db#(virtual FIFO_interface)::set(null, "", "myvinf", myvinf);
    
    $dumpfile("dump.vcd");
    $dumpvars;
endfunction
endmodule
