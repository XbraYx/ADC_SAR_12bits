# ADC SAR de 12 bits en SKY130

Diseño de un convertidor analógico-digital de aproximaciones sucesivas (SAR) en CMOS estándar, orientado a audio básico y a entregar datos a un DSP.

## Especificaciones

| Parámetro | Valor |
|---|---|
| Resolución | 12 bits |
| Tecnología | SkyWater SKY130 |
| Alimentación | 1.8 V |
| Frecuencia de muestreo | 44.1 kHz o 48 kHz |
| Ciclos por conversión | 14 (12 de conversión + 2 de control) |
| Capacitor unitario (referencia) | C_u ≈ 40 fF |

## Arquitectura

- **CDAC dividido:** 6 bits LSB y 6 bits MSB unidos por un capacitor puente.
- **Capacitores:** MIM de SKY130 en metal 3. Los capacitores grandes se forman con unitarios en paralelo, sin modificar su W y L.
- **Capacitor unitario:** 40 fF es la cota mínima por ruido kT/C. Un valor mayor mejora la linealidad; la elección final depende del presupuesto de área.
- **Lógica de control:** RTL con pruebas en FPGA.

## Herramientas

- Intel Quartus (FPGA DE-SoC, dispositivo 5CSXFC6D6F31, programación por JTAG)
- Cadence Virtuoso (diseño a nivel transistor)
- Magic VLSI

## Estructura del repositorio

```
docs/          Requisitos, especificaciones y presentaciones
model/         Modelo a nivel sistema
rtl/           Código fuente y testbenches
fpga/          Proyecto de Quartus y síntesis
analog/        Esquemáticos, simulaciones y layout
measurements/  Resultados medidos (cuando existan)
```

## Cómo probar la lógica en la FPGA

1. Abrir el proyecto de `fpga/` en Quartus.
2. Compilar el diseño.
3. Abrir el Programmer, seleccionar la placa por JTAG y cargar el archivo `.sof`.

## Estado del proyecto

- [ ] Especificaciones
- [ ] Modelo de sistema
- [ ] RTL y verificación
- [ ] Prueba en FPGA
- [ ] Diseño a nivel transistor
- [ ] Layout y simulación post-layout
- [ ] Fabricación y mediciones

## Autor

_Por completar: nombre, institución y contacto._
