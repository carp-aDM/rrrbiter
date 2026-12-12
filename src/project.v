/*
 * Copyright (c) 2024 Your Name
 * SPDX-License-Identifier: Apache-2.0
 */

`default_nettype none

module tt_um_carp_aDM_rrrbiter (
    input  wire [7:0] ui_in,    // Dedicated inputs
    output wire [7:0] uo_out,   // Dedicated outputs
    input  wire [7:0] uio_in,   // IOs: Input path
    output wire [7:0] uio_out,  // IOs: Output path
    output wire [7:0] uio_oe,   // IOs: Enable path (active high: 0=input, 1=output)
    input  wire       ena,      // always 1 when the design is powered, so you can ignore it
    input  wire       clk,      // clock
    input  wire       rst_n     // reset_n - low to reset
);
  
  reg [3:0] grant;
  reg [1:0] ptr;
  reg [2:0] i;
  reg [1:0] client;
  reg granted;
  // All output pins must be assigned. If not used, assign to 0.
  always @(posedge clk) begin
    if (!rst_n) begin
      grant <= 4'b0000;
      ptr <= 2'b00;
    end else if (ena) begin
      grant <= 4'b0000;
      granted = 1'b0;
      for (i = 0; i < 4; i = i + 1) begin
        client = ptr + i[1:0];
        if (!granted && ui_in[{1'b0, client}]) begin
          grant <= 4'b0001 << client;
          ptr <= client + 2'b01;
          granted = 1'b1;
        end
      end
    end
  end

  assign uo_out = {4'b0000, grant};
  assign uio_out = 0;
  assign uio_oe  = 0;

  // List all unused inputs to prevent warnings
  wire _unused = &{ui_in[7:4], uio_in, 1'b0};

endmodule
