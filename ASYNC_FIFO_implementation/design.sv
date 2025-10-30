module ASYNC_FIFO ( 

    input wire wr_rd,        // 1 for write, 0 for read 

    input wire wclk,         // Write clock 

    input wire rclk,         // Read clock 

    input wire reset,        // Reset signal 

    input wire [7:0] data_in, // Data input (assuming 8-bit width for example) 

    output reg [7:0] data_out, // Data output (assuming 8-bit width for example) 

    output reg fifo_full,    // FIFO full flag 

    output reg fifo_empty   // FIFO empty flag 

); 

// Parameter to define the FIFO size 
parameter FIFO_SIZE = 16; 
  
// FIFO memory array 
reg [7:0] fifo_mem [0:FIFO_SIZE-1]; 


endmodule 