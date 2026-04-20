module slave(
//input of slave

input clk,
input rst_n,
input [7:0]data_in,
input mosi,
input cpol,cpha,cs,
input sclk,
//x_pin - Serial input (from external world)
// outputs of slave


output reg miso,
output reg [7:0]data_out,
output reg done,
output reg busy


);




reg [1:0] next_state;
reg [3:0] count;
reg [7:0] shift;
wire falling_edge;
wire rising_edge;
reg pre_sclk;


always @(posedge clk or negedge rst_n)
begin
	if(!rst_n)

pre_sclk <= cpol;
else
	pre_sclk <= sclk;
end


assign rising_edge = (pre_sclk == 0 && sclk ==1);
assign falling_edge =(pre_sclk ==1 && sclk ==0);



always @(posedge clk)
if(!rst_n)
begin

done <= 1'b0;
busy <= 1'b0;
data_out <= 8'd0;
miso <= 1'b0;
count <=0;
miso <=0;


end

else begin
	busy <=0;
	done <= 0;
	if(!cs)begin
		if(count ==0)begin
                  shift <= data_in;
	  end
	  busy <=1;
	  done <=0;

	  


case({cpol,cpha})
2'd0:
//falling edge shifting
//rising edge sample

begin
if(falling_edge)
begin
miso <= shift[7];
end

if(rising_edge)
begin
shift <= {shift[6:0],mosi}; 
if(count==4'b1000)
begin
	data_out <= {shift[6:0],mosi};
done <= 1;
count <= 0;
busy<=0;

end
else
	count <= count+1;

end
end


2'd1:
//rising edge shifting
//falling edge sampling

begin
if(rising_edge)
begin
miso <= shift[7];
end

if(falling_edge)
begin
shift <= {shift[6:0],mosi};
if(count==8)
begin
        data_out <= {shift[6:0],mosi};
done <= 1;
count <= 0;
busy <=0;


end
else
        count <= count+1;

end

end

2'd2:
//rising rdge shifting
//falling edge sampling
begin
if(rising_edge)
begin
miso <= shift[7];
end

if(falling_edge)
begin
shift <= {shift[6:0],mosi};
if(count==8)
begin
        data_out <= {shift[6:0],mosi};
done <= 1;
count <= 0;
busy <=0;


end
else
        count <= count+1;

end

end

2'd3:
//rising edge shifting
//falling edge sampling

begin
if(falling_edge)
begin
miso <= shift[7];
end

if(rising_edge)
begin
shift <= {shift[6:0],mosi};
if(count==4'b1000)
begin
        data_out <= {shift[6:0],mosi};
done <= 1;
count <= 0;
busy <=0;


end
else
        count <= count+1;

end

end
default:begin
	miso <=0;
	done <=0;
	busy <=0;
	
	
end

endcase
end

else
begin
count <= 0;
miso <= 1'bz;
busy <= 1'b0;
done <= 1'b1;


end

end
 endmodule
 
