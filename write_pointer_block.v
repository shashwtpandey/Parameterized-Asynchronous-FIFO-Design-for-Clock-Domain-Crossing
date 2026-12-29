`timescale 1ns / 1ps


module write_pointer #(parameter DEPTH = 8) (

input w_clk,
input rstn,
input w_en,
input [$clog2(DEPTH):0] gry_rptr,


output reg full,
output reg [$clog2(DEPTH):0] bin_wptr,
output reg [$clog2(DEPTH):0] gry_wptr
);

wire [$clog2(DEPTH):0] bin_nxt_ptr;
wire [$clog2(DEPTH):0] gry_nxt_ptr;
wire wr_full;

assign bin_nxt_ptr = bin_wptr + (!full & w_en);
assign gry_nxt_ptr = (bin_nxt_ptr >> 1) ^ bin_nxt_ptr;

always @(posedge w_clk or negedge rstn) begin 
    if(!rstn) begin 
    
    bin_wptr <= 0;
    gry_wptr <= 0;
    
    end else begin 
     //$display("i ran");
    bin_wptr <= bin_nxt_ptr;
    gry_wptr <= gry_nxt_ptr;
    end


end





// Cant we use the same always block for full assignment ? Ans : YES
always @(posedge w_clk or negedge rstn) begin 

    if(!rstn) begin 
    
        full <= 0;
    
    end else begin 
    
        full <= wr_full;
    end

end


assign wr_full = (gry_nxt_ptr == {~gry_rptr[$clog2(DEPTH): $clog2(DEPTH)-1], gry_rptr[$clog2(DEPTH)-2:0]});

initial begin 

//$monitor("full = %b, wr_full = %b, bin_ptr = %b, gry_nxt_ptr = %b, gry_rptr = %b, w_en = %b",
// full,wr_full, bin_wptr,
// gry_nxt_ptr, gry_rptr, w_en);

end

endmodule



