module uart_rx #(
    parameter BAUD_TICKS = 1152
)(
    input clk,
    input rst,
    input rx,
    output reg [7:0] data_out,
    output reg done
);

localparam IDLE  = 2'b00;
localparam START = 2'b01;
localparam DATA  = 2'b10;
localparam STOP  = 2'b11;

reg [1:0] state;
reg [7:0] shift_reg;
reg [2:0] bit_index;
reg [31:0] baud_counter;

always @(posedge clk or posedge rst) begin
    if(rst) begin
        state <= IDLE;
        shift_reg <= 8'd0;
        bit_index <= 3'd0;
        baud_counter <= 32'd0;
        data_out <= 8'd0;
        done <= 1'b0;
    end
    else begin
        done <= 1'b0;

        case(state)

        IDLE: begin
            baud_counter <= 0;
            bit_index <= 0;

            if(rx == 1'b0)
                state <= START;
        end

        START: begin
            if(baud_counter == (BAUD_TICKS/2)-1) begin
                baud_counter <= 0;

                if(rx == 1'b0)
                    state <= DATA;
                else
                    state <= IDLE;
            end
            else
                baud_counter <= baud_counter + 1;
        end

        DATA: begin
            if(baud_counter == BAUD_TICKS-1) begin
                baud_counter <= 0;

                shift_reg[bit_index] <= rx;

                if(bit_index == 3'd7)
                    state <= STOP;
                else
                    bit_index <= bit_index + 1;
            end
            else
                baud_counter <= baud_counter + 1;
        end

        STOP: begin
            if(baud_counter == BAUD_TICKS-1) begin
                baud_counter <= 0;
                data_out <= shift_reg;
                done <= 1'b1;
                state <= IDLE;
            end
            else
                baud_counter <= baud_counter + 1;
        end

        endcase
    end
end

endmodule