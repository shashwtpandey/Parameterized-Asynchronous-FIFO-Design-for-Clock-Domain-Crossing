`timescale 1ns / 1ps


module fifo_mem #(parameter DEPTH = 8, DATA_WIDTH = 16) (

input w_clk,
input r_clk,
input w_en,
input r_en,
input [DATA_WIDTH-1:0] data_in,
output reg [DATA_WIDTH-1:0] data_out,

input [$clog2(DEPTH):0] bin_wptr,
input [$clog2(DEPTH):0] bin_rptr,

input full, empty
);

reg [DATA_WIDTH-1:0] mem [DEPTH-1:0];

// writing section 
always @(posedge w_clk) begin 

if(!full & w_en) begin 
    
    mem[bin_wptr[$clog2(DEPTH)-1:0]] <= data_in;
    //$display("[%0t] WRITE: mem[%0d] <= %h", $time, bin_wptr[$clog2(DEPTH)-1:0], data_in);
    
end else begin 



end

end

// reading section

always @(posedge r_clk) begin 

if(!empty & r_en) begin 
   
    data_out <= mem[bin_rptr[$clog2(DEPTH)-1:0]];

end else begin 



end


end


endmodule