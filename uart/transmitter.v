`include "baud_generator_tx.v"

module transmitter (
    // inputs
    input clk,
    input rst_n,
    input tx_start,
    input [7:0] tx_data,

    // outputs
    output reg tx_pin,
    output reg tx_busy,
    output reg tx_done
);

    wire baud_tick_tx;

    baud_tx #(
        .system_clk(50000000),
        .baud_rate(9600)
    ) inst1 (
        .clk(clk),
        .rst_n(rst_n),
        .baud_tick_tx(baud_tick_tx)
    );

    reg [3:0] count;
    reg [2:0] bit_count;
    reg [2:0] state, next_state;
    reg [7:0] shift_register;

    parameter [2:0] 
        idle  = 3'b000,
        start = 3'b001,
        data  = 3'b010,
        stop  = 3'b011;

    // State register
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            state    <= 0;
            tx_pin   <= 0;
            tx_busy  <= 0;
            tx_done  <= 0;
        end else begin
            state <= next_state;
        end
    end

    // Next state logic
    always @(*) begin
        next_state = state;

        case (state)
            idle: begin
                if (tx_start)
                    next_state = start;
                else
                    next_state = idle;
            end

            start: begin
                if (baud_tick_tx)
                    next_state = data;
                else
                    next_state = start;
            end

            data: begin
                if (baud_tick_tx && bit_count == 3'b111)
                    next_state = stop;
                else
                    next_state = data;
            end

            stop: begin
                if (baud_tick_tx)
                    next_state = idle;
                else
                    next_state = stop;
            end
        endcase
    end

    // Output logic
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            tx_pin         <= 0;
            tx_busy        <= 0;
            tx_done        <= 0;
            count          <= 0;
            bit_count      <= 0;
            shift_register <= 0;
        end else begin
            case (state)

                idle: begin
                    count     <= 4'b0;
                    tx_pin    <= 1'b1;
                    tx_busy   <= 1'b0;
                    tx_done   <= 1'b0;
                    bit_count <= 0;

                    if (tx_start == 1'b1) begin
                        tx_busy <= 1'b1;
                    end
                end

                start: begin
                    tx_pin <= 1'b0;

                    if (baud_tick_tx) begin
                        count          <= 1'b0;
                        bit_count      <= 0;
                        shift_register <= tx_data;
                    end
                end

                data: begin
                    if (baud_tick_tx) begin
                        tx_pin <= shift_register[0];
                        shift_register <= {1'b1, shift_register[7:1]};

                        if (bit_count != 7)
                            bit_count <= bit_count + 1;
                    end
                end

                stop: begin
                    if (baud_tick_tx) begin
                        tx_pin  <= 1'b1;
                        tx_done <= 1'b1;
                        tx_busy <= 1'b0;
                    end
                end

            endcase
        end
    end

endmodule
