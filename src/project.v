/*
 * Copyright (c) 2026 Sandra Avila Baez
 * SPDX-License-Identifier: Apache-2.0
 */

`default_nettype none

module tt_um_SandraAvi20_comparador_4bits (
    input  wire [7:0] ui_in,    // Dedicated inputs: ui_in[3:0] = A, ui_in[7:4] = B
    output wire [7:0] uo_out,   // Dedicated outputs: [0]=A>B, [1]=A==B, [2]=A<B
    input  wire [7:0] uio_in,   // IOs: Input path
    output wire [7:0] uio_out,  // IOs: Output path
    output wire [7:0] uio_oe,   // IOs: Enable path (active high: 0=input, 1=output)
    input  wire       ena,      // always 1 when the design is powered, so you can ignore it
    input  wire       clk,      // clock
    input  wire       rst_n     // reset_n - low to reset
);

  wire [3:0] a = ui_in[3:0];
  wire [3:0] b = ui_in[7:4];

  // Salidas del comparador sin signo de 4 bits:
  // gt -> A > B
  // eq -> A == B
  // lt -> A < B
  wire gt = (a > b);
  wire eq = (a == b);
  wire lt = (a < b);

  // All output pins must be assigned. If not used, assign to 0.
  assign uo_out  = {5'b00000, lt, eq, gt};
  assign uio_out = 8'b0000_0000;
  assign uio_oe  = 8'b0000_0000;

  // List all unused inputs to prevent warnings
  wire _unused = &{ena, clk, rst_n, uio_in, 1'b0};

endmodule
