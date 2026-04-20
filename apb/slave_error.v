module slave_error(
input [7:0]paddr,
input clk,rst_n,
output reg pslverr);
always @(posedge clk or negedge rst_n)
begin
if(!rst_n)
	pslverr = 1'b0;
else
begin
        
if(paddr > 8'd255)
 pslverr = 1'b1;
else
pslverr= 1'b0;
end
end
endmodule

