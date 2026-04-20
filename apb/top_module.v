`include "master.v"
`include "slave.v"
`include "decoder.v"
`include "mux.v"
`include "slave_error.v"

module top_module(
input clk,
input rst_n,
input transfer,
input read_write,
input [7:0]write_paddr,
input [7:0]write_data,
input [7:0]read_paddr,
output [7:0]read_data,
output  pslverr);

// Internal wires to connect system to master
wire pwrite;
wire penable;
wire psel0,psel1,psel2,psel3;
wire master_psel;
wire [7:0]paddr;
wire [7:0]pwdata;
wire pready;
wire pready0,pready1,pready2,pready3;
wire [7:0] prdata0,prdata1,prdata2,prdata3;
wire [7:0] prdata[3:0] ;
wire [7:0] prdata_mux;
wire slverr;


apb_master a1(
.clk(clk),
.rst_n(rst_n),
.transfer(transfer),
.read_write(read_write),
.write_paddr(write_paddr),
.write_data(write_data),
.read_paddr(read_paddr),
.pwrite(pwrite),
.penable(penable),
.master_psel(master_psel),
.paddr(paddr),
.pwdata(pwdata),
.pready(pready),
.prdata(prdata_mux),
.read_data(read_data));


decoder a2(
.paddr(paddr),
.psel_in(master_psel),
.psel0(psel0),
.psel1(psel1),
.psel2(psel2),
.psel3(psel3));


slave s1(
.clk(clk),
.rst_n(rst_n),
.pwrite(read_write),
.psel(psel0),
.penable(penable),
.paddr(paddr),
.pwdata(pwdata),
.pready(pready0),
.prdata(prdata0));

slave s2(
.clk(clk),
.rst_n(rst_n),
.pwrite(read_write),
.psel(psel1),
.penable(penable),
.paddr(paddr),
.pwdata(pwdata),
.pready(pready1),
.prdata(prdata1));

slave s3(
.clk(clk),
.rst_n(rst_n),
.pwrite(read_write),
.psel(psel2),
.penable(penable),
.paddr(paddr),
.pwdata(pwdata),
.pready(pready2),
.prdata(prdata2));

slave s4(
.clk(clk),
.rst_n(rst_n),
.pwrite(read_write),
.psel(psel3),
.penable(penable),
.paddr(paddr),
.pwdata(pwdata),
.pready(pready3),
.prdata(prdata3));


mux a3(
.psel0(psel0),
.psel1(psel1),
.psel2(psel2),
.psel3(psel3),
.prdata0(prdata0),
.prdata1(prdata1),
.prdata2(prdata2),
.prdata3(prdata3),
.prdata(prdata_mux),
.pready0(pready0),
.pready1(pready1),
.pready2(pready2),
.pready3(praeady3),
.pready(pready));

slave_error a4(
	.clk(clk),
	.rst_n(rst_n),
	.paddr(paddr),
	.pslverr(slverr));


assign read_data = prdata_mux;
assign pslverr = slverr;
endmodule

