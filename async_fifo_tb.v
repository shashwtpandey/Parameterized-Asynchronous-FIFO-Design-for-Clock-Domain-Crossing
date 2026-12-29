`timescale 1ns / 1ps

module async_fifo_tb;

parameter DEPTH = 8;
parameter DATA_WIDTH = 16;

// Signal declarations
reg rd_clk, wr_clk;
reg rd_rstn, wr_rstn;
reg rd_en, wr_en;

reg  [DATA_WIDTH-1:0] data_in;
wire [DATA_WIDTH-1:0] data_out;

wire empty, full;

// Instantiate the DUT
async_fifo #(DEPTH, DATA_WIDTH) dut (
    .r_clk(rd_clk),
    .w_clk(wr_clk),
    .r_rstn(rd_rstn),
    .w_rstn(wr_rstn),
    .r_en(rd_en),
    .w_en(wr_en),
    .data_in(data_in),
    .data_out(data_out),
    .full(full),
    .empty(empty)
);

// Generate independent read (20 MHz) and write (16.67 MHz) clocks
always #25 rd_clk = ~rd_clk;
always #30 wr_clk = ~wr_clk;

// Initialization and reset
initial begin
    rd_clk <= 0; wr_clk <= 0;
    rd_en <= 0;  wr_en <= 0;
    data_in <= 0;
    rd_rstn <= 0; wr_rstn <= 0;

    #40;  // Reset duration
    rd_rstn <= 1; wr_rstn <= 1;
end

// Write operation
initial begin
    #50;
    repeat (5) begin
        @(posedge wr_clk);
        if (!full) begin
            wr_en <= 1;
            data_in <= data_in + 1;
        end
        @(posedge wr_clk);  // 1-cycle pulse
        wr_en <= 0;
    end
end

// Monitor output
initial begin
    $monitor("[%0t] data_out = %0d, empty = %b, rd_en = %b", $time, data_out, empty, rd_en);
end

// Read operation
initial begin
    #500;  // Ensure writes complete
    repeat (5) begin
        @(posedge rd_clk);
        if (!empty) begin
            rd_en <= 1;
        end
        @(posedge rd_clk);  // 1-cycle pulse
        rd_en <= 0;
    end

    #100;
    $finish;
end

endmodule
