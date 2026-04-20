module master (
//input of master

input clk,
input rst_n,
input [7:0]data_in,
input start,
input miso,
input cpol,cpha,
input [1:0]slave_sel,
// outputs of master

output reg sclk,
output reg mosi,
output reg cs1,cs2,cs3,
output reg [7:0]data_out,
// output reg done,
// output reg busy

output done,
output busy


);


parameter [1:0] idle = 2'b00,
                load = 2'b01,
                transfer = 2'b10,
                stop = 2'b11;

reg [1:0] state;
reg [1:0] next_state;
reg [3:0] count;
reg [7:0] shift;
wire falling_edge;
wire rising_edge;
reg pre_sclk;

assign rising_edge = (pre_sclk == 0 && sclk ==1);
assign falling_edge =(pre_sclk ==1 && sclk ==0);


always @(posedge clk or negedge rst_n)
begin
if(!rst_n)
state <= 0;
else
state <= next_state;

end

always @(*)
begin
case(state)

idle:
begin
//busy=0;
//done=0;
cs1=1;
cs2=1;
cs3=1;

if(start)
next_state = load;
else
next_state = idle;
end


load:
begin
//busy=1;
//done=0;
 case(slave_sel)
          2'b00 :begin cs1=0;cs2=1;cs3=1;end
          2'b01 :begin cs1=1;cs2=0;cs3=1;end
          2'b10 :begin cs1=1;cs2=1;cs3=0;end
          default :begin cs1=1;cs2=1;cs3=1;end
endcase
next_state = transfer;
end


transfer:
begin
//	busy =1;
//	done=0;
/*case(slave_sel)
          2'b00 :begin cs1=0;cs2=1;cs3=1;end
          2'b01 :begin cs1=1;cs2=0;cs3=1;end
          2'b10 :begin cs1=1;cs2=1;cs3=0;end
          default :begin cs1=1;cs2=1;cs3=1;end
endcase
*/


if(count ==4'b0111)
next_state = stop;
else
next_state = transfer;
end

stop:
begin
cs1=1;
cs2=1;
cs3=1;
//busy=0;done=1;

next_state = idle;
end

endcase
end

always @(posedge clk or negedge rst_n)
begin
	if(!rst_n)
	   sclk <= 1'b0;
   else 
	   begin
		   if((state == idle)||(state == load)||(state == stop))
	  sclk <= cpol;
  if(state == transfer)
	sclk <= ~sclk;
end
end

always @(posedge clk or negedge rst_n)
begin
	if(!rst_n)

pre_sclk <= cpol;
else
	pre_sclk <= sclk;
end


always @(posedge clk or negedge rst_n)
begin
if(!rst_n)
begin

state <= idle;
sclk <= 1'b0;
//done <= 1'b0;
//busy <= 1'b0;
mosi <= 1'b0;

end

else begin
case(state)

idle:
begin
 cs1 <= 1'b1;
 cs2 <= 1'b1;
cs3<=1'b1;
// done <= 1'b0;
// busy <= 1'b0;
end

load:
begin

// busy <= 1'b1;
shift <= data_in;
count <= 0;
// done <=0;
if(cpha==0)
	mosi <= data_in[7];
end

transfer:
begin
//busy <=1;
//done<=0;
case({cpol,cpha})
2'd0:
//falling edge shifting
//rising edge sample

begin
if(falling_edge)
begin
mosi <= shift[7];
end

if(rising_edge)
begin
shift <= {shift[6:0],miso}; 
count <= count+1'b1;
end
end

2'd1:
//rising edge shifting
//falling edge sampling

begin
if(rising_edge)
begin
mosi <= shift[7];
end

if(falling_edge)
begin
shift <= {shift[6:0],miso};
count <= count+1'b1;
end
end


2'd2:
//rising edge shifting
//falling edge sampling
begin
if(rising_edge)
begin
mosi <= shift[7];
end

if(falling_edge)
begin
shift <= {shift[6:0],miso};
count <= count+1'b1;
end
end

2'd3:
//rising edge shifting
//falling edge sampling

begin
if(rising_edge)
begin
mosi <= shift[7];
end

if(falling_edge)
begin
shift <= {shift[6:0],miso};
count <= count+1'b1;
end
end
default:begin mosi=0; end

endcase
end

stop:
begin
data_out <= shift;
	cs1 <= 1'b1;
	cs2<=1'b1;
	cs3 <= 1'b1;


//busy <= 1'b0;
//done <= 1'b1;
end

endcase
end
end
assign busy = (state != idle);
assign done = (state == stop);
 endmodule
 
