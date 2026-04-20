module slave(
input clk,
input rst_n,
input pwrite,
input psel,
input penable,
input [7:0]paddr,
input [7:0]pwdata,
output reg pready,
output reg [7:0]prdata);

reg  [7:0] mem[256:0];
integer i;
always @(posedge clk or negedge rst_n)
begin
if(!rst_n)
begin
pready <= 0;
prdata <=0;

for(i=0;i<256;i=i+1)
mem[i]<=0;
end
else
begin
pready <=1;
if(psel && penable)
begin
if(pwrite)
mem[paddr] <= pwdata;
else
prdata <= mem[paddr];
end
end
end
endmodule


