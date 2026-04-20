module tb;
reg clk;
reg rst_n;
reg start;
reg [7:0] data_in;
//reg [7:0] s_data_in;
reg cpol;
reg cpha;

//wire [7:0]m_data_out;
wire [7:0]s_data_out;
wire done;
//wire s_done;
wire busy;
//wire s_busy;

top dut(
.clk(clk),
.rst_n(rst_n),
.data_in(data_in),
//.s_data_in(s_data_in),
.start(start),
.cpol(cpol),
.cpha(cpha),
//.m_busy(m_busy),
//.m_done(m_done),
.busy(busy),
.done(done),
//.m_data_out(data_out),
.s_data_out(s_data_out)
);

always #5 clk = ~clk;
initial begin

clk=0;rst_n=0;

#10 rst_n=1;

#10 data_in=8'b1011_1000;cpol=1'b0;cpha=1'b0;


#10 start=1;
#100 start=1'b0;



#200 $finish;

end

initial begin
$monitor("Time=%0t | clk=%b | rst_n=%b | m_data_in=%b | start=%b | s_data_out=%b |  done=%b |busy=%b |cpol=%0b|cpha=%0b",$time,clk,rst_n,data_in,start,s_data_out,done,busy,cpol,cpha);
        $dumpfile("spi.vcd");
        $dumpvars(0,tb);
end
endmodule

                                


