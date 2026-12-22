# ============================================================
# QuestaSim - ADC SAR
# ============================================================

# Ir a la carpeta donde están los archivos Verilog/SystemVerilog
cd "C:/Users/LeonelTemp/Downloads/fisico"


# Crear librería de trabajo
if {[file exists work]} {
    vdel -lib work -all
}

vlib work
vmap work work

# ============================================================
# COMPILAR
# ============================================================

vlog -sv ADC_SAR.v
vlog -sv sar_controller.v
vlog -sv sar_register.v
vlog -sv tb_ADC_SAR.v

# ============================================================
# INICIAR SIMULACIÓN
# ============================================================

vsim -voptargs=+acc work.tb_ADC_SAR

# ============================================================
# AGREGAR SEÑALES A WAVE
# ============================================================

add wave -divider "TESTBENCH"
add wave sim:/tb_ADC_SAR/*

# Señales internas del DUT
add wave -divider "SAR_CONTROLLER"
add wave sim:/tb_ADC_SAR/dut/*

# ============================================================
# EJECUTAR
# ============================================================

run 10 us

# Ajustar waveform
wave zoom full