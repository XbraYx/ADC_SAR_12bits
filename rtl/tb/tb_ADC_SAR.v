`timescale 1ns/1ps

module tb_ADC_SAR;

    parameter N_BITS = 12;

    //==================================================
    // Parámetros de la señal
    //==================================================

    parameter SAMPLE_PERIOD  = 100000;
    parameter SAMPLES_PERIOD = 100;

    parameter FS_HZ  = 10000;
    parameter FIN_HZ = 100;

    parameter TS = 10000;

    //==================================================
    // Señales del ADC
    //==================================================

    reg clk;
    reg rst;
    reg start;
    wire comparator_out;

    wire busy;
    wire done;

    wire [N_BITS-1:0] sar_code_result;
    wire [N_BITS-1:0] sar_code;

    //==================================================
    // Señal de entrada
    //==================================================

    reg [N_BITS-1:0] vin_code;

    //==================================================
    // Arreglo de muestras de la senoide
    //==================================================

    reg [N_BITS-1:0] sine_samples [0:SAMPLES_PERIOD-1];

    integer sample_index;

    //==================================================
    // DUT
    //==================================================

    ADC_SAR #(
        .N_BITS(N_BITS)
    ) dut (
        .clk              (clk),
        .rst              (rst),
        .start            (start),
        .comparator_out   (comparator_out),

        .busy             (busy),
        .done             (done),
        .sar_code         (sar_code),
        .sar_code_result  (sar_code_result)
    );

    //==================================================
    // Generador de clock
    // 100 MHz
    //
    // Periodo = 10 ns
    //==================================================

    initial begin
        clk = 1'b0;

        forever #5 clk = ~clk;
    end

    //==================================================
    // DAC ideal
    //
    // Por ahora:
    //
    // DAC_code = SAR_code
    //==================================================

    wire [N_BITS-1:0] dac_code;

    assign dac_code = sar_code;

    //==================================================
    // Comparador ideal
    //
    // VIN >= VDAC
    //==================================================

    assign comparator_out = (vin_code >= dac_code);

    //==================================================
    // Generación de la tabla de seno
    //==================================================

    real angle;
    real sine_value;
    real normalized_value;

    integer i;
    integer code_value;

    initial begin

        for (i = 0; i < SAMPLES_PERIOD; i = i + 1) begin

            angle = 2.0 * 3.141592653589793 *
                    i / SAMPLES_PERIOD;

            sine_value = $sin(angle);

            normalized_value =
                    (1.0 + sine_value) / 2.0;

            code_value =
                    $rtoi(
                        normalized_value *
                        ((1 << N_BITS) - 1)
                        + 0.5
                    );

            sine_samples[i] = code_value;

            //==========================================
            // DEBUG
            //==========================================

            $display(
                "i=%0d | sine=%f | normalized=%f | code=%0d",
                i,
                sine_value,
                normalized_value,
                code_value
            );

        end

    end

    //==================================================
    // MONITOR DEL ADC
    //==================================================

    //==================================================
    // SAMPLE & HOLD
    //
    // Fs = 10 kHz
    // Ts = 100 us
    //==================================================

    initial begin

        sample_index = 0;
        vin_code     = {N_BITS{1'b0}};

        wait(rst == 1'b0);

        vin_code = sine_samples[sample_index];

        forever begin

            // Mantener la muestra actual durante Ts
            #(SAMPLE_PERIOD);

            // Avanzar a la siguiente muestra
            sample_index = sample_index + 1;

            // Después de 100 muestras volvemos a la muestra 0
            if (sample_index == SAMPLES_PERIOD)
                sample_index = 0;

            // Tomar nueva muestra
            vin_code = sine_samples[sample_index];

            $display(
                "SAMPLE/HOLD | TIME=%0t ns | SAMPLE=%0d | VIN=%0d (%b)",
                $time,
                sample_index,
                vin_code,
                vin_code
            );

        end

    end



    //==================================================
    // VERIFICACION NOMINAL: 100 MUESTRAS
    //==================================================

    integer conversion_count;
    integer error_count;
    integer timeout_count;

    reg [N_BITS-1:0] expected_code;

    initial begin

        rst              = 1'b1;
        start            = 1'b0;
        conversion_count = 0;
        error_count      = 0;

        // Reset inicial
        #20;
        rst = 1'b0;

        // Esperar a que el S&H inicialice VIN
        #100;

         //==============================================
        // BLOQUE 1: VERIFICACION DE 100 CONVERSIONES
        //==============================================

        $display("");
        $display("========================================");
        $display(" INICIO DE PRUEBA: 100 CONVERSIONES");
        $display("========================================");

        conversion_count = 0;
        error_count      = 0;

        // Esperar a que el ADC esté en reposo.
        wait (busy === 1'b0);
        wait (done === 1'b0);

        repeat (SAMPLES_PERIOD) begin

            // Esperar la siguiente muestra del Sample & Hold.
            // La entrada se mantiene estable durante SAMPLE_PERIOD.
            @(vin_code);

            // Capturar la muestra que se va a convertir.
            expected_code = vin_code;

            // Solicitar una conversión con un pulso de START.
            @(negedge clk);
            start = 1'b1;

            @(negedge clk);
            start = 1'b0;

            // Esperar a que DONE suba, con timeout.
            timeout_count = 0;

            while ((done !== 1'b1) &&
                   (timeout_count < 100)) begin
                @(posedge clk);
                #1;
                timeout_count = timeout_count + 1;
            end

            if (done !== 1'b1) begin

                error_count = error_count + 1;

                $display(
                    "FAIL TIMEOUT | VIN esperado=%0d",
                    expected_code
                );

                $display("Prueba abortada por timeout.");
                $finish;

            end
            else begin

                // DONE ya subió. Esperar su flanco de bajada
                // antes de leer y comparar el resultado.
                @(negedge done);
                #1;

                conversion_count = conversion_count + 1;

                if (sar_code_result !== expected_code) begin

                    error_count = error_count + 1;

                    $display(
                        "FAIL | TIME=%0t | VIN esperado=%0d | SAR=%0d",
                        $time,
                        expected_code,
                        sar_code_result
                    );

                end
                else begin

                    $display(
                        "PASS | TIME=%0t | VIN=%0d | SAR=%0d",
                        $time,
                        expected_code,
                        sar_code_result
                    );

                end

            end

            // Asegurar que el ADC terminó antes de otra solicitud.
            wait (busy === 1'b0);
            wait (done === 1'b0);

        end


        //==============================================
        // BLOQUE 2: VERIFICACION DE RESET
        //==============================================

        $display("");
        $display("========================================");
        $display(" BLOQUE 2: VERIFICACION DE RESET");
        $display("========================================");

        start = 1'b0;

        wait (busy === 1'b0);
        wait (done === 1'b0);

        // Aplicar reset de forma sincronizada con el reloj.
        @(negedge clk);
        rst = 1'b1;

        repeat (2) @(negedge clk);

        if ((busy !== 1'b0) || (done !== 1'b0)) begin

            error_count = error_count + 1;

            $display(
                "FAIL RESET | BUSY=%b | DONE=%b",
                busy,
                done
            );

        end
        else begin

            $display("PASS RESET | BUSY=0 | DONE=0");

        end

        // Liberar reset.
        rst = 1'b0;

        repeat (2) @(negedge clk);


        //==============================================
        // BLOQUE 3: RECUPERACION DESPUES DEL RESET
        //==============================================

        $display("");
        $display("========================================");
        $display(" BLOQUE 3: PRUEBA DE RECUPERACION");
        $display("========================================");

        // Esperar una muestra estable y capturarla ANTES
        // de iniciar la conversión.
        @(vin_code);
        expected_code = vin_code;

        wait (busy === 1'b0);
        wait (done === 1'b0);

        @(negedge clk);
        start = 1'b1;

        @(negedge clk);
        start = 1'b0;

        // Esperar DONE con timeout.
        timeout_count = 0;

        while ((done !== 1'b1) &&
               (timeout_count < 100)) begin
            @(posedge clk);
            #1;
            timeout_count = timeout_count + 1;
        end

        if (done !== 1'b1) begin

            error_count = error_count + 1;

            $display("FAIL RECUPERACION | TIMEOUT");

        end
        else begin

            // Comparar solo después del flanco de bajada de DONE.
            @(negedge done);
            #1;

            $display(
                "CHECK RECUPERACION | VIN esperado=%0d | VIN actual=%0d | SAR=%0d",
                expected_code,
                vin_code,
                sar_code_result
            );

            if (sar_code_result !== expected_code) begin

                error_count = error_count + 1;

                $display(
                    "FAIL RECUPERACION | Esperado=%0d | Obtenido=%0d",
                    expected_code,
                    sar_code_result
                );

            end
            else begin

                $display(
                    "PASS RECUPERACION | VIN=%0d | SAR=%0d",
                    expected_code,
                    sar_code_result
                );

            end

        end


        //==============================================
        // RESUMEN FINAL
        //==============================================

        $display("");
        $display("========================================");
        $display(" RESUMEN DE VERIFICACION");
        $display(" Conversiones nominales: %0d",
                 conversion_count);
        $display(" Errores acumulados: %0d",
                 error_count);

        if (error_count == 0)
            $display(" RESULTADO GLOBAL: PASS");
        else
            $display(" RESULTADO GLOBAL: FAIL");

        $display("========================================");

        $finish;

    end

endmodule