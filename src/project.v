`default_nettype none

module tt_um_ALU (
    input  wire [7:0] ui_in,    // Entradas dedicadas
    output wire [7:0] uo_out,   // Salidas dedicadas
    input  wire [7:0] uio_in,   // IOs: Ruta de entrada
    output wire [7:0] uio_out,  // IOs: Ruta de salida
    output wire [7:0] uio_oe,   // IOs: Habilitación de salida (0 = entrada, 1 = salida)
    input  wire       ena,      // Siempre 1 cuando el diseño tiene energía
    input  wire       clk,      // Reloj
    input  wire       rst_n     // Reset activo en bajo
);

  // Cable interno para conectar el resultado de la ALU
  wire [3:0] alu_result;

  // Instancia de tu ALU conectada a los pines físicos de Tiny Tapeout
  ALU mi_alu (
      .A      (ui_in[3:0]),   // A en los primeros 4 bits de ui_in
      .B      (ui_in[7:4]),   // B en los últimos 4 bits de ui_in
      .CTRL   (uio_in[2:0]),  // CTRL en los primeros 3 bits de uio_in
      .RESULT (alu_result)    // Resultado hacia el cable interno
  );

  // Asignación de salidas dedicadas
  assign uo_out[3:0] = alu_result;
  assign uo_out[7:4] = 4'b0000; // Pines de salida sin usar en 0

  // Configurar todos los pines bidireccionales (uio) como entradas
  assign uio_out = 8'b0000_0000;
  assign uio_oe  = 8'b0000_0000;

  // Evitar advertencias de síntesis por señales no usadas
  wire _unused = &{ena, clk, rst_n, uio_in[7:3], 1'b0};

endmodule

// ============================================================================
// Módulo ALU combinacional de 4 bits
// ============================================================================
module ALU
  (
    input  [3:0] A,
    input  [3:0] B,
    input  [2:0] CTRL,
    output [3:0] RESULT
  );
  
  reg [3:0] RES;
  
  always @ (*)
    begin
      case(CTRL)
        3'b000: RES = A & B;
        3'b001: RES = A | B;
        3'b010: RES = A + B;
        3'b100: RES = A - B;
        3'b011: RES = A * B;
        3'b101: RES = A / B;
        default: RES = 4'b0000;
      endcase
    end
  
  assign RESULT = RES;
endmodule
