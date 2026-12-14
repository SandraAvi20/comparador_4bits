`default_nettype none
`timescale 1ns / 1ps

/* Testbench para comparador de 4 bits:
   - ui_in[3:0] = A (0..15)
   - ui_in[7:4] = B (0..15)
   - uo_out[0]    = A > B
   - uo_out[1]    = A == B
   - uo_out[2]    = A < B
*/
module tb ();

  initial begin
    $dumpfile("tb.fst");
    $dumpvars(0, tb);
  end

  reg clk;
  reg rst_n;
  reg ena;
  reg [7:0] ui_in;
  reg [7:0] uio_in;
  wire [7:0] uo_out;
  wire [7:0] uio_out;
  wire [7:0] uio_oe;
`ifdef GL_TEST
  wire VPWR = 1'b1;
  wire VGND = 1'b0;
`endif

  tt_um_SandraAvi20_comparador_4bits user_project (
`ifdef GL_TEST
      .VPWR(VPWR),
      .VGND(VGND),
`endif
      .ui_in  (ui_in),
      .uo_out (uo_out),
      .uio_in (uio_in),
      .uio_out(uio_out),
      .uio_oe (uio_oe),
      .ena    (ena),
      .clk    (clk),
      .rst_n  (rst_n)
  );

  // Reloj de referencia opcional (100 MHz -> 10 ns)
  initial begin
    clk = 1'b0;
    forever #5 clk = ~clk;
  end

  // Estímulos y comprobación automática (solo si no se usa cocotb como driver principal)
`ifndef COCOTB_SIM
  integer a_val, b_val;
  reg exp_gt, exp_eq, exp_lt;
  integer errors;

  initial begin
    errors = 0;
    ena    = 1'b1;
    rst_n  = 1'b0;
    ui_in  = 8'h00;
    uio_in = 8'h00;
    #20;
    rst_n  = 1'b1;
    #10;

    for (a_val = 0; a_val < 16; a_val = a_val + 1) begin
      for (b_val = 0; b_val < 16; b_val = b_val + 1) begin
        ui_in = {b_val[3:0], a_val[3:0]};
        #5;

        exp_gt = (a_val > b_val);
        exp_eq = (a_val == b_val);
        exp_lt = (a_val < b_val);

        if (uo_out[2:0] !== {exp_lt, exp_eq, exp_gt}) begin
          $display("ERROR A=%0d B=%0d -> uo_out[2:0]=%b (esperado gt=%b eq=%b lt=%b)",
                   a_val, b_val, uo_out[2:0], exp_gt, exp_eq, exp_lt);
          errors = errors + 1;
        end
      end
    end

    if (errors == 0)
      $display("EXITO: 256 combinaciones verificadas sin errores.");
    else
      $display("FALLO: Se encontraron %0d errores.", errors);

    $finish;
  end
`endif

endmodule
