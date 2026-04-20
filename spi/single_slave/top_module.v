`include "master.v"
`include "slave.v"

module top(
input clk,
input rst_n,
input start,
input [7:0] data_in,
input cpol,
input cpha,

output [7:0]s_data_out,
output done,
output busy
);

wire sclk;
wire miso;
wire mosi;
wire [7:0]master_out;
wire cs;

master inst1(
.clk(clk),
.rst_n(rst_n),
.data_in(data_in),
.sclk(sclk),
.start(start),
.cpol(cpol),
.cpha(cpha),
.miso(miso),
.cs(cs),
.busy(busy),
.done(done),
.data_out(master_out),
.mosi(mosi)
);


slave inst2(
.clk(clk),
.rst_n(rst_n),
.data_in(master_out),
.sclk(sclk),
.cpol(cpol),
.cpha(cpha),
.miso(miso),
.cs(cs),
.busy(busy),
.done(done),
.data_out(s_data_out),
.mosi(mosi)
);

//assign m_data_out = master_out;
endmodule




