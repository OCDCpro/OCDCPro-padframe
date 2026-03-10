// SPDX-FileCopyrightText: © 2025 XXX Authors
// SPDX-License-Identifier: Apache-2.0

`default_nettype none

module chip_core (
    input  wire rst,
    input  wire sys_clk,
    input  wire uart_clk,
    output wire user_io_0,
    input  wire uart_rx,
    output wire uart_tx,
    output wire user_io_1,
    output wire user_io_2,
    output wire user_io_3,
    output wire user_io_4,
    output wire cs_1,
    output wire cs_2,
    input  wire spi_miso,
    output wire spi_mosi,
    output wire spi_sclk,
    output wire status_unlock,
    output wire status_fault,
    output wire status_busy
);

    reg [4:0] counter;

    always @(posedge sys_clk or posedge rst) begin
        if (rst) begin
            counter <= 5'd0;
        end else begin
            counter <= counter + 5'd1;
        end
    end

    assign user_io_0 = counter[0];

    assign uart_tx = uart_rx;
    assign user_io_1 = counter[1];
    assign user_io_2 = counter[2];
    assign user_io_3 = counter[3];
    assign user_io_4 = counter[4];
    assign cs_1 = uart_clk;
    assign cs_2 = rst;
    assign spi_mosi = spi_miso;
    assign spi_sclk = 0;
    assign status_unlock = 0;
    assign status_fault = 0;
    assign status_busy = 0;

endmodule

`default_nettype wire
