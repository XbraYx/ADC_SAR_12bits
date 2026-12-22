transcript on
if {[file exists rtl_work]} {
	vdel -lib rtl_work -all
}
vlib rtl_work
vmap work rtl_work

vlog -vlog01compat -work work +incdir+C:/Users/LeonelTemp/Downloads/fisico {C:/Users/LeonelTemp/Downloads/fisico/ADC_SAR.v}
vlog -vlog01compat -work work +incdir+C:/Users/LeonelTemp/Downloads/fisico {C:/Users/LeonelTemp/Downloads/fisico/sar_register.v}
vlog -vlog01compat -work work +incdir+C:/Users/LeonelTemp/Downloads/fisico {C:/Users/LeonelTemp/Downloads/fisico/sar_controller.v}

