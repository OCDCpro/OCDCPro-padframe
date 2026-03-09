// SPDX-FileCopyrightText: © 2025 LibreLane Template Contributors
// SPDX-License-Identifier: Apache-2.0

`default_nettype none

module chip_top
(
    `ifdef USE_POWER_PINS
    inout wire IOVDD_PAD,
    inout wire IOVSS_PAD,
    inout wire VDD11_PAD,
    inout wire VSS12_PAD,
    inout wire VDD19_PAD,
    inout wire VSS18_PAD,
    `endif
    inout  wire rst_PAD,
    inout  wire sys_clk_PAD,
    inout  wire uart_clk_PAD,
    inout  wire user_io_0_PAD,
    inout  wire uart_rx_PAD,
    inout  wire uart_tx_PAD,
    inout  wire user_io_1_PAD,
    inout  wire user_io_2_PAD,
    inout  wire user_io_3_PAD,
    inout  wire user_io_4_PAD,
    inout  wire cs_1_PAD,
    inout  wire cs_2_PAD,
    inout  wire spi_miso_PAD,
    inout  wire spi_mosi_PAD,
    inout  wire spi_sclk_PAD,
    inout  wire status_unlock_PAD,
    inout  wire status_fault_PAD,
    inout  wire status_busy_PAD
);

    wire rst;
    wire sys_clk;
    wire uart_clk;
    wire user_io_0;
    wire uart_rx;
    wire uart_tx;
    wire user_io_1;
    wire user_io_2;
    wire user_io_3;
    wire user_io_4;
    wire cs_1;
    wire cs_2;
    wire spi_miso;
    wire spi_mosi;
    wire spi_sclk;
    wire status_unlock;
    wire status_fault;
    wire status_busy;

    (* keep *)
    sg13g2_IOPadIOVdd iovdd_pad  (
        `ifdef USE_POWER_PINS
        .iovdd  (IOVDD_PAD),
        .iovss  (IOVSS_PAD),
        .vdd    (VDD19_PAD),
        .vss    (VSS18_PAD)
        `endif
    );

    (* keep *)
    sg13g2_IOPadIOVss iovss_pad  (
        `ifdef USE_POWER_PINS
        .iovdd  (IOVDD_PAD),
        .iovss  (IOVSS_PAD),
        .vdd    (VDD19_PAD),
        .vss    (VSS18_PAD)
        `endif
    );

    (* keep *)
    sg13g2_IOPadVdd vdd19_pad  (
        `ifdef USE_POWER_PINS
        .iovdd  (IOVDD_PAD),
        .iovss  (IOVSS_PAD),
        .vdd    (VDD19_PAD),
        .vss    (VSS18_PAD)
        `endif
    );

    (* keep *)
    sg13g2_IOPadVdd vdd11_pad  (
        `ifdef USE_POWER_PINS
        .iovdd  (IOVDD_PAD),
        .iovss  (IOVSS_PAD),
        .vdd    (VDD11_PAD),
        .vss    (VSS12_PAD)
        `endif
    );

    (* keep *)
    sg13g2_IOPadVss vss18_pad  (
        `ifdef USE_POWER_PINS
        .iovdd  (IOVDD_PAD),
        .iovss  (IOVSS_PAD),
        .vdd    (VDD19_PAD),
        .vss    (VSS18_PAD)
        `endif
    );

    (* keep *)
    sg13g2_IOPadVss vss12_pad  (
        `ifdef USE_POWER_PINS
        .iovdd  (IOVDD_PAD),
        .iovss  (IOVSS_PAD),
        .vdd    (VDD11_PAD),
        .vss    (VSS12_PAD)
        `endif
    );


    // Pin1: rst - Input
    sg13g2_IOPadIn rst_pad (
        `ifdef USE_POWER_PINS
        .iovdd  (IOVDD_PAD),
        .iovss  (IOVSS_PAD),
        .vdd    (VDD19_PAD),
        .vss    (VSS18_PAD),
        `endif
        .p2c    (rst),
        .pad    (rst_PAD)
    );

    // Pin2: sys_clk - Input
    sg13g2_IOPadIn sys_clk_pad (
        `ifdef USE_POWER_PINS
        .iovdd  (IOVDD_PAD),
        .iovss  (IOVSS_PAD),
        .vdd    (VDD19_PAD),
        .vss    (VSS18_PAD),
        `endif
        .p2c    (sys_clk),
        .pad    (sys_clk_PAD)
    );

    // Pin3: uart_clk - Input
    sg13g2_IOPadIn uart_clk_pad (
        `ifdef USE_POWER_PINS
        .iovdd  (IOVDD_PAD),
        .iovss  (IOVSS_PAD),
        .vdd    (VDD19_PAD),
        .vss    (VSS18_PAD),
        `endif
        .p2c    (uart_clk),
        .pad    (uart_clk_PAD)
    );

    // Pin4: user_io_0 - Output
    sg13g2_IOPadOut30mA user_io_0_pad (
        `ifdef USE_POWER_PINS
        .iovdd  (IOVDD_PAD),
        .iovss  (IOVSS_PAD),
        .vdd    (VDD19_PAD),
        .vss    (VSS18_PAD),
        `endif
        .c2p    (user_io_0),
        .pad    (user_io_0_PAD)
    );

    // Pin5: uart_rx - Input
    sg13g2_IOPadIn uart_rx_pad (
        `ifdef USE_POWER_PINS
        .iovdd  (IOVDD_PAD),
        .iovss  (IOVSS_PAD),
        .vdd    (VDD19_PAD),
        .vss    (VSS18_PAD),
        `endif
        .p2c    (uart_rx),
        .pad    (uart_rx_PAD)
    );

    // Pin6: uart_tx - Output
    sg13g2_IOPadOut30mA uart_tx_pad (
        `ifdef USE_POWER_PINS
        .iovdd  (IOVDD_PAD),
        .iovss  (IOVSS_PAD),
        .vdd    (VDD19_PAD),
        .vss    (VSS18_PAD),
        `endif
        .c2p    (uart_tx),
        .pad    (uart_tx_PAD)
    );

    // Pin7: user_io_1 - Output
    sg13g2_IOPadOut30mA user_io_1_pad (
        `ifdef USE_POWER_PINS
        .iovdd  (IOVDD_PAD),
        .iovss  (IOVSS_PAD),
        .vdd    (VDD19_PAD),
        .vss    (VSS18_PAD),
        `endif
        .c2p    (user_io_1),
        .pad    (user_io_1_PAD)
    );

    // Pin8: user_io_2 - Output
    sg13g2_IOPadOut30mA user_io_2_pad (
        `ifdef USE_POWER_PINS
        .iovdd  (IOVDD_PAD),
        .iovss  (IOVSS_PAD),
        .vdd    (VDD19_PAD),
        .vss    (VSS18_PAD),
        `endif
        .c2p    (user_io_2),
        .pad    (user_io_2_PAD)
    );

    // Pin9: user_io_3 - Output
    sg13g2_IOPadOut30mA user_io_3_pad (
        `ifdef USE_POWER_PINS
        .iovdd  (IOVDD_PAD),
        .iovss  (IOVSS_PAD),
        .vdd    (VDD19_PAD),
        .vss    (VSS18_PAD),
        `endif
        .c2p    (user_io_3),
        .pad    (user_io_3_PAD)
    );

    // Pin10: user_io_4 - Output
    sg13g2_IOPadOut30mA user_io_4_pad (
        `ifdef USE_POWER_PINS
        .iovdd  (IOVDD_PAD),
        .iovss  (IOVSS_PAD),
        .vdd    (VDD19_PAD),
        .vss    (VSS18_PAD),
        `endif
        .c2p    (user_io_4),
        .pad    (user_io_4_PAD)
    );

    // Pin13: cs_1 - Output
    sg13g2_IOPadOut30mA cs_1_pad (
        `ifdef USE_POWER_PINS
        .iovdd  (IOVDD_PAD),
        .iovss  (IOVSS_PAD),
        .vdd    (VDD19_PAD),
        .vss    (VSS18_PAD),
        `endif
        .c2p    (cs_1),
        .pad    (cs_1_PAD)
    );

    // Pin14: cs_2 - Output
    sg13g2_IOPadOut30mA cs_2_pad (
        `ifdef USE_POWER_PINS
        .iovdd  (IOVDD_PAD),
        .iovss  (IOVSS_PAD),
        .vdd    (VDD19_PAD),
        .vss    (VSS18_PAD),
        `endif
        .c2p    (cs_2),
        .pad    (cs_2_PAD)
    );

    // Pin15: spi_miso - Input
    sg13g2_IOPadIn spi_miso_pad (
        `ifdef USE_POWER_PINS
        .iovdd  (IOVDD_PAD),
        .iovss  (IOVSS_PAD),
        .vdd    (VDD19_PAD),
        .vss    (VSS18_PAD),
        `endif
        .p2c    (spi_miso),
        .pad    (spi_miso_PAD)
    );

    // Pin16: spi_mosi - Output
    sg13g2_IOPadOut30mA spi_mosi_pad (
        `ifdef USE_POWER_PINS
        .iovdd  (IOVDD_PAD),
        .iovss  (IOVSS_PAD),
        .vdd    (VDD19_PAD),
        .vss    (VSS18_PAD),
        `endif
        .c2p    (spi_mosi),
        .pad    (spi_mosi_PAD)
    );

    // Pin17: spi_sclk - Output
    sg13g2_IOPadOut30mA spi_sclk_pad (
        `ifdef USE_POWER_PINS
        .iovdd  (IOVDD_PAD),
        .iovss  (IOVSS_PAD),
        .vdd    (VDD19_PAD),
        .vss    (VSS18_PAD),
        `endif
        .c2p    (spi_sclk),
        .pad    (spi_sclk_PAD)
    );

    // Pin21: status_unlock - Output
    sg13g2_IOPadOut30mA status_unlock_pad (
        `ifdef USE_POWER_PINS
        .iovdd  (IOVDD_PAD),
        .iovss  (IOVSS_PAD),
        .vdd    (VDD19_PAD),
        .vss    (VSS18_PAD),
        `endif
        .c2p    (status_unlock),
        .pad    (status_unlock_PAD)
    );

    // Pin22: status_fault - Output
    sg13g2_IOPadOut30mA status_fault_pad (
        `ifdef USE_POWER_PINS
        .iovdd  (IOVDD_PAD),
        .iovss  (IOVSS_PAD),
        .vdd    (VDD19_PAD),
        .vss    (VSS18_PAD),
        `endif
        .c2p    (status_fault),
        .pad    (status_fault_PAD)
    );

    // Pin23: status_busy - Output
    sg13g2_IOPadOut30mA status_busy_pad (
        `ifdef USE_POWER_PINS
        .iovdd  (IOVDD_PAD),
        .iovss  (IOVSS_PAD),
        .vdd    (VDD19_PAD),
        .vss    (VSS18_PAD),
        `endif
        .c2p    (status_busy),
        .pad    (status_busy_PAD)
    );

    chip_core core (
        .rst            (rst),
        .sys_clk        (sys_clk),
        .uart_clk       (uart_clk),
        .user_io_0      (user_io_0),
        .uart_rx        (uart_rx),
        .uart_tx        (uart_tx),
        .user_io_1      (user_io_1),
        .user_io_2      (user_io_2),
        .user_io_3      (user_io_3),
        .user_io_4      (user_io_4),
        .cs_1           (cs_1),
        .cs_2           (cs_2),
        .spi_miso       (spi_miso),
        .spi_mosi       (spi_mosi),
        .spi_sclk       (spi_sclk),
        .status_unlock  (status_unlock),
        .status_fault   (status_fault),
        .status_busy    (status_busy)
    );

endmodule

`default_nettype wire
