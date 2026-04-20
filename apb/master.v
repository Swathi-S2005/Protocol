module apb_master (
//system to master input
input clk,
input rst_n,
input transfer,
input read_write,
input [7:0]write_paddr,
input [7:0]write_data,
input [7:0]read_paddr,
//master to system output 
output reg [7:0]read_data,

//master to slave input
output reg pwrite,
output  reg penable,
output reg master_psel,
output reg [7:0]paddr,
output reg [7:0]pwdata,

// slave to master input
input pready,
input  [7:0]prdata);


reg [1:0]state;
reg [1:0]next_state;

parameter [1:0]idle = 2'b00,
                set_up = 2'b01,
                access = 2'b10;
  
 
always @(posedge clk or negedge rst_n)
begin
if(!rst_n)
begin
state<=idle;
paddr <=0;
pwdata<=0;
master_psel<=0;
penable<=0;
pwrite<=0;
read_data<=0;

end
else 
 state <= next_state;
end

always @(*)
begin

case(state)

idle:
begin
if( transfer)
next_state = set_up;
else
next_state = idle;
end

set_up:
begin
next_state = access;
end

access:
begin 
if(pready)
begin
if(transfer)
next_state =set_up;
else
next_state = idle;
end
else
next_state = access;
end
endcase
end

// output state
always @(posedge clk or negedge rst_n)
begin
if(!rst_n)
begin
master_psel <=0;
penable <=0;
pwrite <=0;
read_data <=0;
paddr <=0;
pwdata <= 0;
end

else
begin
case(state)
idle:
begin
	master_psel <= 1'b0;
        penable <= 1'b0;
end

set_up:
begin
 master_psel <= 1'b1;
 penable <= 1'b0;
 pwrite <= read_write;
 if(read_write)
 begin
 paddr <= write_paddr;
 pwdata <= write_data;
 end
 else
 paddr <= read_paddr;
end

access:
begin
 master_psel <= 1'b1;
 penable <= 1'b1;


 if(!read_write )
begin
  read_data <= prdata;
 end

end
endcase
end
end
endmodule

