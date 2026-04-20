`include "master.v"
`include "slave.v"

module top(
input clk,
input rst_n,
input start,
input [7:0] data_in,
input cpol,
input cpha,
input[1:0] slave_sel,
output  [7:0]s_data_out,
output done,
output busy
);
wire miso;
wire sclk;
wire miso1,mis02,miso3;
wire mosi;
wire [7:0]master_out;
wire cs1,cs2,cs3;
wire [7:0]data_out1,data_out2,data_out3;
wire done1,done2,done3;
wire busy1,busy2,busy3;


master inst1(
.clk(clk),
.rst_n(rst_n),
.data_in(data_in),
.sclk(sclk),
.start(start),
.cpol(cpol),
.cpha(cpha),
.slave_sel(slave_sel),
.miso(miso),
.busy(busy),
.done(done),
.data_out(master_out),
.mosi(mosi),
.cs1(cs1),
.cs2(cs2),
.cs3(cs3)
);


slave inst2(
.clk(clk),
.rst_n(rst_n),
.data_in(master_out),
.sclk(sclk),
.cpol(cpol),
.cpha(cpha),
.miso(miso1),
.cs(cs1),
.busy(busy1),
.done(done1),
.data_out(data_out1),
.mosi(mosi)
);

slave inst3(
.clk(clk),
.rst_n(rst_n),
.data_in(master_out),
.sclk(sclk),
.cpol(cpol),
.cpha(cpha),
.miso(miso2),
.cs(cs2),
.busy(busy2),
.done(done2),
.data_out(data_out2),
.mosi(mosi)
);

slave inst4(
.clk(clk),
.rst_n(rst_n),
.data_in(master_out),
.sclk(sclk),
.cpol(cpol),
.cpha(cpha),
.miso(miso3),
.cs(cs3),
.busy(busy3),
.done(done3),
.data_out(data_out3),
.mosi(mosi)
);


assign done = (!cs1)?done1:
	       (!cs2)?done2:
	       (!cs3)?done3:1'b0;

assign busy = (!cs1)? busy1:
	(!cs2) ? busy2:
	(!cs3) ? busy3:1'b0;


assign miso = (!cs1)?miso1:
	(!cs2)?miso2:
	(!cs3)?miso3:1'b0;


assign s_data_out = (!cs1)?data_out1:
	(!cs2) ? data_out2:
	(!cs3) ? data_out3 :1'b0;




endmodule




