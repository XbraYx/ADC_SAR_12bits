module sar_register #(
    parameter N_BITS = 12
)(
    input clk,
    input rst,

    // Control para modificar el bit actual
    input load_bit,
    input clear_bit,

    // Fin de conversión
    input done,

    // Índice del bit que estamos resolviendo
    input [$clog2(N_BITS)-1:0] bit_index,

    // Código SAR interno
    output reg [N_BITS-1:0] sar_code,

    // Resultado de la conversión
    output reg [N_BITS-1:0] sar_code_result
);


    // =========================================================
    // REGISTRO SAR INTERNO
    // =========================================================

    always @(posedge clk or posedge rst) begin

        if (rst) begin

            sar_code        <= {N_BITS{1'b0}};
            sar_code_result <= {N_BITS{1'b0}};

        end

        else begin

            // -------------------------------------------------
            // Modificar SAR durante la conversión
            // -------------------------------------------------

            if (load_bit) begin

                sar_code[bit_index] <= 1'b1;

            end

            else if (clear_bit) begin

                sar_code[bit_index] <= 1'b0;

            end


            // -------------------------------------------------
            // Conversión terminada
            // -------------------------------------------------

            if (done) begin

                // Guardamos el resultado final
                sar_code_result <= sar_code;

                // Limpiamos el registro interno
                sar_code <= {N_BITS{1'b0}};

            end

        end

    end

endmodule