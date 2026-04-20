module tb_apb;
// inputs from system
reg clk;
reg rst_n;
reg transfer;
reg read_write;
reg [7:0]write_paddr;
reg [7:0]write_data;
reg [7:0]read_paddr;


// output to system

wire [7:0]read_data;
wire pslverr;


// Instantiation

top_module uut(
.clk(clk),
.rst_n(rst_n),
.transfer(transfer),
.read_write(read_write),
.write_paddr(write_paddr),
.write_data(write_data),
.read_paddr(read_paddr),
.read_data(read_data),
.pslverr(pslverr));

always #5 clk = ~clk;

initial begin
clk=0;
rst_n=0;
transfer=0;
read_write=0;
write_paddr=0;
write_data=0;
read_paddr=0;

#10 rst_n=1;

// WRITE
#10
transfer=1;
read_write=1;
write_paddr=8'd128;
write_data=8'd6;

#30   // allow FSM to finish write
transfer=0;

// READ
#20
transfer=1;
read_write=0;
read_paddr=8'd128;

#30   // allow read to complete
transfer=0;

#20 $finish;
end
initial begin
	$dumpfile("apb.vcd");
	$dumpvars(0,tb_apb);
	$monitor("Time=%0t|clk=%b|rst_n=%b|transfer=%b|read_write=%b|write_paddr=%b|write_data=%b|read_paddr=%b|read_data=%b|pslverr=%b",$time,clk,rst_n,transfer,read_write,write_paddr,write_data,read_paddr,read_data,pslverr);
	end
	endmodule

