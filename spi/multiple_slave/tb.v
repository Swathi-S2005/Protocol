module tb;
reg clk;
reg rst_n;
reg start;
reg [7:0] data_in;
reg cpol;
reg cpha;
reg [1:0]slave_sel;
wire [7:0]s_data_out;
wire done;
wire busy;

top dut(
.clk(clk),
.rst_n(rst_n),
.data_in(data_in),
.start(start),
.slave_sel(slave_sel),
.cpol(cpol),
.cpha(cpha),
.busy(busy),
.done(done),
.s_data_out(s_data_out)
);

always #5 clk = ~clk;
initial begin

clk=0;rst_n=0;

#10 rst_n=1;

#10 data_in=8'b1011_1000;cpol=1'b0;cpha=1'b0;slave_sel=2'b01;



#10  start=1;
//#100 start=1'b0;



#200 $finish;

end

initial begin
$monitor("Time=%0t | clk=%b | rst_n=%b | m_data_in=%b | start=%b | s_data_out=%b |  done=%b |busy=%b |cpol=%0b|cpha=%0b|slave_sel=%ob",$time,clk,rst_n,data_in,start,s_data_out,done,busy,cpol,cpha,slave_sel);
        $dumpfile("spi.vcd");
        $dumpvars(0,tb);
end
endmodule

                                


