`timescale 1ns / 1ps

module read_pointer #(parameter DEPTH = 8)(
input r_clk,
input rstn,
input r_en,
input [$clog2(DEPTH):0] gry_wptr,

output reg empty,
output reg [$clog2(DEPTH):0] gry_rptr,
output reg [$clog2(DEPTH):0] bin_rptr
);
wire [$clog2(DEPTH):0] bin_nxt_ptr;
wire [$clog2(DEPTH):0] gry_nxt_ptr;
wire r_emp;

assign bin_nxt_ptr = bin_rptr + (!empty & r_en);
assign gry_nxt_ptr = (bin_nxt_ptr >> 1) ^ bin_nxt_ptr;


always @(posedge r_clk or negedge rstn) begin 

    if(!rstn) begin 
    
        gry_rptr <= 0;
        bin_rptr <= 0;
    
    end else begin 
       
       
        bin_rptr <= bin_nxt_ptr;
        
        gry_rptr <= gry_nxt_ptr;    
        
    end
end

always @(posedge r_clk or negedge rstn) begin 
    
    if(!rstn) begin 
    
           empty <= 1;
        
    end else begin 
    
           empty <= r_emp;
    
    end

end

assign r_emp = (gry_wptr == gry_nxt_ptr);

initial begin 

//$monitor("empty = %b, r_en = %b, bin_rptr = %b", empty, r_en, bin_rptr);


end

endmodule
