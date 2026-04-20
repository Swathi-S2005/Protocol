module baud_tx #( parameter system_clk = 50000000, baud_rate = 9600)(
input clk,
input rst_n,
output reg  baud_tick_tx);


localparam clock_divider = system_clk / baud_rate;
localparam baud= $clog2(clock_divider);
reg [baud-1:0]count;

always @(posedge clk or negedge rst_n)
begin
if(!rst_n)
begin
count <= 1'b0;
baud_tick_tx <= 1'b0;
end

else
begin
if(count== clock_divider-1)
begin
      count <= 1'b0;
      baud_tick_tx <= 1'b1;
end
else
begin
 count <= count + 1'b1;
 baud_tick_tx <= 1'b0;
end
end
end
endmodule

