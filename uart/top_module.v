`include "transmitter.v"
`include "receiver.v"

module top(
input clk,
input rst_n,
input [7:0]data_in,
input tx_start,
output error,
output tx_busy,
output  tx_done,
output  ready,
output [7:0]data_out);

wire tx_pin;
wire tx_busy_n;
wire tx_done_n;
wire [7:0]out;
wire rx_done;
wire error_n;
//Instantiate transmitter

transmitter t1(
.clk(clk),
.rst_n(rst_n),
.tx_start(tx_start),
.tx_data(data_in),
.tx_pin(tx_pin),
.tx_busy(tx_busy_n),
.tx_done(tx_done_n));

//Instantiate receiver

receiver t2(
.clk(clk),
.rst_n(rst_n),
.rx_pin(tx_pin),
.rx_data(out),
.ready(rx_done),
.error(error_n));

//instantiate 

assign tx_busy = tx_busy_n;
assign tx_done = tx_done_n;
assign data_out = out;
assign ready = rx_done;
assign error = error_n;

endmodule
