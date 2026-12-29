`timescale 1ns / 1ps

module async_fifo #(parameter DEPTH = 8, DATA_WIDTH = 16)(
    input r_clk, w_clk, 
    input r_rstn, w_rstn,
    input r_en, w_en,
    
    input [DATA_WIDTH-1:0] data_in,
    output [DATA_WIDTH-1:0] data_out,
    
    output full, empty
    );
    
    
    wire [$clog2(DEPTH):0] rptr, wptr;
    wire [$clog2(DEPTH):0] gry_rptr, gry_wptr;
    
    wire [$clog2(DEPTH):0] read_pointer_synced, write_pointer_synced;
    
    
    write_pointer #(DEPTH) wr_pointer_inst(
    w_clk,
    w_rstn,
    w_en,
    read_pointer_synced,
    full,
    wptr,
    gry_wptr
    );
    
    
    read_pointer #(DEPTH) rd_pointer_inst(
    r_clk,
    r_rstn,
    r_en,
    
    write_pointer_synced,
    empty,
    
    gry_rptr,
    rptr
    );
    
    
    flop_synchronizer #(DEPTH) ff_sync_one(
        
        w_clk, 
        w_rstn,
        gry_rptr,
        read_pointer_synced
    
    );
    
    
    flop_synchronizer #(DEPTH) ff_sync_two(
    
        r_clk,
        r_rstn,
        gry_wptr,
        write_pointer_synced
    );

    
    fifo_mem #(DEPTH, DATA_WIDTH) fifo_inst(
        w_clk,
        r_clk,
        w_en,
        r_en,
        data_in,
        data_out,
        wptr,
        rptr,
        full,
        empty  
    );
endmodule
