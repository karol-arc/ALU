// Code your testbench here
// or browse Examples
// Code your testbench here
// or browse Examples
`timescale 1ns / 1ps
module ALU_ts();
  
  reg [3:0] A_tb, B_tb;
  reg [4:0] CTRL_tb;
  
  wire [3:0] RESULT_tb;
  
 ALU U1
  (
    .A(A_tb),
    .B(B_tb),
    .CTRL(CTRL_tb),
    .RESULT(RESULT_tb)
  );
  
  initial
    begin
      $dumpfile("dump.vcd");
      $dumpvars(0, ALU_ts);
      A_tb = 4'd5;
      B_tb = 4'd3;
    end
  
  initial
    begin
      CTRL_tb = 3'b000; #30;
      CTRL_tb = 3'b001; #30;
      CTRL_tb = 3'b010; #30;
      CTRL_tb = 3'b100; #30;
      CTRL_tb = 3'b011; #30;
      CTRL_tb = 3'b101; #30;
      
    end
  
endmodule
