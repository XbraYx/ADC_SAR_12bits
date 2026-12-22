module sar_controller #(
    parameter N_BITS = 12
)(
    input clk,
    input rst,

    input start,
    input comparator_out,

    output reg [$clog2(N_BITS)-1:0] bit_index,
    output reg load_bit,
    output reg clear_bit,

    output reg busy,
    output reg done
);

    localparam INDEX_WIDTH = $clog2(N_BITS);

    // =========================================================
    // ESTADOS DE LA FSM
    // =========================================================

    localparam [2:0] IDLE      = 3'd0,
                       SET_BIT  = 3'd1,
                       WAIT_DAC = 3'd2,
                       COMPARE  = 3'd3,
                       NEXT_BIT = 3'd4,
                       DONE     = 3'd5;

    reg [2:0] state;
    reg [2:0] next_state;

    reg [INDEX_WIDTH-1:0] next_bit_index;


    // =========================================================
    // REGISTROS DE ESTADO
    // =========================================================

    always @(posedge clk or posedge rst) begin

        if (rst) begin
            state     <= IDLE;
            bit_index <= N_BITS - 1;
        end

        else begin
            state     <= next_state;
            bit_index <= next_bit_index;
        end

    end


    // =========================================================
    // LÓGICA DE TRANSICIÓN
    // =========================================================

    always @(*) begin

        // Valores por defecto
        next_state     = state;
        next_bit_index = bit_index;

        case (state)

            // -------------------------------------------------
            // IDLE
            // -------------------------------------------------

            IDLE: begin

                if (start) begin
                    // Comenzamos por el MSB
                    next_bit_index = N_BITS - 1;
                    next_state     = SET_BIT;
                end

            end


            // -------------------------------------------------
            // SET_BIT
            // -------------------------------------------------

            SET_BIT: begin
                // Esperamos al DAC para pasar al siguiente estado
                next_state = WAIT_DAC;
            end


            // -------------------------------------------------
            // WAIT_DAC
            // -------------------------------------------------

            WAIT_DAC: begin
                // Por ahora esperamos un ciclo
                next_state = COMPARE;
            end


            // -------------------------------------------------
            // COMPARE
            // -------------------------------------------------

            COMPARE: begin
                // Siguiente estado
                next_state = NEXT_BIT;
            end


            // -------------------------------------------------
            // NEXT_BIT
            // -------------------------------------------------

            NEXT_BIT: begin

                // Si llegamos a 0 ya pasamos por todos los bits
                if (bit_index == 0) begin
                    next_state = DONE;
                end

                else begin
                    // Pasamos al siguiente bit
                    next_bit_index = bit_index - 1'b1;
                    next_state     = SET_BIT;
                end

            end


            // -------------------------------------------------
            // DONE
            // -------------------------------------------------

            DONE: begin
                // Volvemos al inicio de la máquina
                next_state = IDLE;
            end


            // -------------------------------------------------
            // DEFAULT
            // -------------------------------------------------

            default: begin
                next_state     = IDLE;
                next_bit_index = N_BITS - 1;
            end

        endcase

    end


    // =========================================================
    // SALIDAS DE CONTROL
    // =========================================================

    always @(*) begin

        // Valores por defecto
        load_bit  = 1'b0;
        clear_bit = 1'b0;
        busy      = 1'b0;
        done      = 1'b0;

        case (state)

            // -------------------------------------------------
            // SET_BIT
            // -------------------------------------------------

            SET_BIT: begin
                // Ordenamos al SAR Register colocar
                // el bit actual en '1'.
                load_bit = 1'b1;
                busy     = 1'b1;
            end


            // -------------------------------------------------
            // WAIT_DAC
            // -------------------------------------------------

            WAIT_DAC: begin
                busy = 1'b1;
            end


            // -------------------------------------------------
            // COMPARE
            // -------------------------------------------------

            COMPARE: begin
                // Si comparator_out = 1, el bit permanece en 1.
                // Si comparator_out = 0, limpiamos el bit.

                busy = 1'b1;

                if (!comparator_out) begin
                    clear_bit = 1'b1;
                end

            end


            // -------------------------------------------------
            // NEXT_BIT
            // -------------------------------------------------

            NEXT_BIT: begin
                // Todavía estamos procesando bits
                busy = 1'b1;
            end


            // -------------------------------------------------
            // DONE
            // -------------------------------------------------

            DONE: begin
                done = 1'b1;
            end


            // -------------------------------------------------
            // DEFAULT
            // -------------------------------------------------

            default: begin
                busy = 1'b0;
                done = 1'b0;
            end

        endcase

    end

endmodule