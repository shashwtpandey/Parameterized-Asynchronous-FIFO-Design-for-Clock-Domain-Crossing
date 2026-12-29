`timescale 1ns / 1ps


module flop_synchronizer #(parameter DEPTH = 8) (
input clk,
input rstn,

input [$clog2(DEPTH):0] in_addr,
output reg [$clog2(DEPTH):0] out_addr
);

reg [$clog2(DEPTH):0] aux;

// Two-stage flip-flop synchronizer for crossing Gray-coded pointers across clock domains
always @(posedge clk or negedge rstn) begin 

if(!rstn) begin 
    
    aux <= 0;
    out_addr <= 0;

end else begin 

    aux <= in_addr;
    out_addr <= aux;


end

end

initial begin 

//$monitor("in_addr = %b, out_addr = %b", in_addr, out_addr);

end

endmodule
