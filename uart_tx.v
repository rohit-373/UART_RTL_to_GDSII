module uart_tx #(
    parameter BAUD_TICKS = 1152
)(
    input clk,
    input rst,
    input start,
    input [7:0] data_in,
    output reg tx,
    output reg done
);

localparam IDLE  = 2'b00;
localparam START = 2'b01;
localparam DATA  = 2'b10;
localparam STOP  = 2'b11;

reg [1:0] state;
reg [7:0] data_reg;
reg [2:0] bit_cnt;
reg [31:0] baud_counter;

always @(posedge clk or posedge rst) begin
    if(rst) begin
        state <= IDLE;
        tx <= 1'b1;
        done <= 1'b0;
        bit_cnt <= 3'd0;
        baud_counter <= 32'd0;
    end
    else begin
        done <= 1'b0;

        case(state)

        IDLE: begin
            tx <= 1'b1;
            bit_cnt <= 3'd0;
            baud_counter <= 32'd0;

            if(start) begin
                data_reg <= data_in;
                state <= START;
            end
        end

        START,
        DATA,
        STOP: begin

            if(baud_counter == BAUD_TICKS-1) begin
                baud_counter <= 0;

                case(state)

                START: begin
                    tx <= 1'b0;
                    state <= DATA;
                end

                DATA: begin
                    tx <= data_reg[bit_cnt];

                    if(bit_cnt == 3'd7)
                        state <= STOP;
                    else
                        bit_cnt <= bit_cnt + 1;
                end

                STOP: begin
                    tx <= 1'b1;
                    done <= 1'b1;
                    state <= IDLE;
                end

                endcase
            end
            else
                baud_counter <= baud_counter + 1;

        end

        endcase
    end
end

endmodule