module tb;
reg clk,rst_n;
reg [7:0]data_in;
reg tx_start;
wire error;
wire tx_busy;
wire tx_done;
wire ready;
wire [7:0]data_out;

top  inst3(
.clk(clk),
.rst_n(rst_n),
.data_in(data_in),
.tx_start(tx_start),
.error(error),
.tx_busy(tx_busy),
.tx_done(tx_done),
.ready(ready),
.data_out(data_out));


always #5 clk = ~clk;
initial begin
clk=0;rst_n=0;tx_start=0;data_in=8'b10101111;
#20 rst_n=1;data_in=8'b10101111;tx_start=1;
//#20 tx_start=0;
#1050000;
$finish;

end
initial begin
$monitor("rst_n=%b|tx_start=%b|data_in=%b|data_out=%b|error=%b|tx_busy=%b|tx_done=%b|ready=%b",rst_n,tx_start,data_in,data_out,error,tx_busy,tx_done,ready);
$dumpfile("uart.vcd");
$dumpvars(0,tb);
end
endmodule

