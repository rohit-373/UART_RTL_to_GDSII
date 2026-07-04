module uart_top # (
  parameter tx_clk_freq = 11_059_200, rx_clk_freq = 11_059_200
)(
    input tx_clk,
    input rx_clk,
    input rst,
    input start,
    input [7:0] data_in,
    output [7:0] data_out,
    output tx_done,
    output rx_done
);

wire serial_line;

uart_tx #(
  .BAUD_TICKS(tx_clk_freq/9600)
) TX (
    .clk(tx_clk),
    .rst(rst),
    .start(start),
    .data_in(data_in),
    .tx(serial_line),
    .done(tx_done)
);

uart_rx #(
  .BAUD_TICKS(rx_clk_freq/9600)
) RX (
    .clk(rx_clk),
    .rst(rst),
    .rx(serial_line),
    .data_out(data_out),
    .done(rx_done)
);

endmodule