`include "baud_generator_rx.v"

module receiver (
    // Inputs
    input clk,
    input rst_n,
    input rx_pin,

    // Outputs
    output reg [7:0] rx_data,
    output reg ready,
    output reg error
);

    reg [2:0] state;
    reg [2:0] next_state;
    reg [3:0] count_16bit;
    reg [7:0] shift_register;
    reg [3:0] count;
    wire baud_tick_rx;

    parameter [2:0] 
        idle  = 3'b000,
        start = 3'b001,
        data  = 3'b010,
        stop  = 3'b011;

    baud_rx #(
        .system_clk(100000000),
        .baud_rate(9600),
        .oversampling(16)
    ) inst2 (
        .clk(clk),
        .rst_n(rst_n),
        .baud_tick_rx(baud_tick_rx)
    );

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            state          <= idle;
            rx_data        <= 8'h00;
            ready          <= 1'b0;
            error          <= 1'b0;
            count          <= 0;
            count_16bit    <= 0;
        end else begin
            ready <= 0;

            case (state)

                idle: begin
                    if (!rx_pin) begin
                        count        <= 4'b0000;
                        count_16bit  <= 4'b0000;
                        state        <= start;
                    end
                end

                start: begin
                    if (baud_tick_rx) begin
                        count_16bit <= count_16bit + 1;

                        if (count_16bit == 8 && !rx_pin) begin
                            count_16bit <= 0;
                            state       <= data;
                        end else begin
                            state <= idle;
                        end
                    end
                end

                data: begin
                    if (baud_tick_rx) begin
                        if (count_16bit == 8) shift_register <= {rx_pin, shift_register[7:1]};
                        if (count_16bit == 15) begin
                            count_16bit    <= 0;

                            if (count == 4'b0111) begin
                                count <= 0;
                                state <= stop;
                            end else begin
                                count <= count + 1;
                                state <= data;
                            end
                        end else begin
                            count_16bit <= count_16bit + 1'b1;
                        end
                    end
                end

                stop: begin
                    if (baud_tick_rx) begin
                        if(count_16bit==15) state <= idle;
                        if (count_16bit == 8) begin
                            if (rx_pin) begin
                                rx_data <= shift_register;
                                ready   <= 1'b1;
                                error   <= 0;
                            end else begin
                                error <= 1'b1;
                            end
             
                            
                        end else begin
                            count_16bit <= count_16bit + 1;
                        end
                    end
                end

            endcase
        end
    end

endmodule
