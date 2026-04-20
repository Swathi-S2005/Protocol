module tb;
reg clk;
reg rst_n;
reg start;
reg [7:0] data_in;
reg cpol;
reg cpha;

wire [7:0]s_data_out;
wire done;
wire busy;

top dut(
.clk(clk),
.rst_n(rst_n),
.data_in(data_in),
.start(start),
.cpol(cpol),
.cpha(cpha),
.busy(busy),
.done(done),
.s_data_out(s_data_out)
);

always #5 clk = ~clk;

task reset;
begin
rst_n =0;
start =0;
#20 rst_n =1;
end
endtask


task mode( input c_pol , input c_pha);
begin
cpol = c_pol;
cpha = c_pha;

$display("cpol=%0b|cpha =%0b",c_pol,c_pha);

end
endtask


task spi_trans( input [7:0]data);
begin
data_in=data;

start =1;

#10 start =0;

wait(done);

$display("clk=%0b|rst_n=%0b|busy=%0b|done=%0b|data_in=%0b|data_out=%0b",clk,rst_n,busy,done,data,s_data_out);
end

endtask

initial begin
clk=0;

reset;

mode(0,0);
spi_trans(8'b1011_1010);


mode(1,1);

spi_trans(8'b1011_1010);


#200 $finish;


end

initial  begin
$dumpfile("spi.vcd");
$dumpvars(0,tb);
end

endmodule

