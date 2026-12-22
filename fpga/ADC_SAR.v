module ADC_SAR #(
    parameter N_BITS = 12
)(
    input clk,
    input rst,
    input start,

    // Por ahora esta señal representa la salida
    // del comparador.
    input comparator_out,

    // Salidas de control/estado
    output busy,
    output done,

    // Código actual del SAR
    output [N_BITS-1:0] sar_code_result,
    output [N_BITS-1:0] sar_code
);

    localparam INDEX_WIDTH = $clog2(N_BITS);

    // =========================================================
    // SEÑALES INTERNAS
    // =========================================================

    wire [INDEX_WIDTH-1:0] bit_index;

    wire load_bit;
    wire clear_bit;


    // =========================================================
    // SAR CONTROLLER
    // =========================================================

    sar_controller #(
        .N_BITS(N_BITS)
    ) u_sar_controller (
        .clk            (clk),
        .rst            (rst),
        .start          (start),
        .comparator_out (comparator_out),

        .bit_index      (bit_index),
        .load_bit       (load_bit),
        .clear_bit      (clear_bit),

        .busy           (busy),
        .done           (done)
    );


    // =========================================================
    // SAR REGISTER
    // =========================================================

    sar_register #(
        .N_BITS(N_BITS)
    ) u_sar_register (
        .clk            (clk),
        .rst            (rst),

        .load_bit       (load_bit),
        .clear_bit      (clear_bit),

        .done           (done),

        .bit_index      (bit_index),

        .sar_code       (sar_code),
        .sar_code_result(sar_code_result)
    );

endmodule