# Notas del PDK · Lab01

**Nombre:Alejandro Tierrablanca** 
**PDK_ROOT que usé:**/foss/designs/pdks
**Versión del PDK (hash de `ciel ls`):**1689ac3f2dc763876eaf967227c7dfe831b031ae
## 1. Tres celdas por dentro

Llena la tabla con `./pdk_info.sh <celda>` (o `make celda CELDA=<celda>`).
La tercera celda la eliges tú.

| Celda | Área (µm²) | Ancho × Alto (µm) | Sitios unithd | Pines de señal |
| --- | --- | --- | --- | --- |
| sky130_fd_sc_hd__nand2_1 | 3.7536 | 1.380 2.720 | 1 | A, B, Y, VGND, VNB, VPB, VPWR |
| sky130_fd_sc_hd__dfrtp_1 | 20.5200 | 5.520 2.720 | 4 | CLK, D, Q, RESET_B, VGND, VNB, VPB, VPWR |
| sky130_fd_sc_hd__inv_1 | 2.2464 | 0.920 2.720 | 1 | A, Y, VGND, VNB, VPB, VPWR |

## 2. Corners disponibles

Uno por renglón, como aparecen en el nombre del `.lib` (por ejemplo `tt_025C_1v80`).

- - tt_025C_1v80 (Típico, 25°C, 1.8V)
- ss_100C_1v60 (Lento, 100°C, 1.6V)
- ff_n40C_1v95 (Rápido, -40°C, 1.95V)

## 3. Preguntas

1. ¿Por qué todas las celdas tienen el mismo alto?
   - Porque en el diseño de circuitos integrados se usan "celdas estándar". Todas comparten los mismos rieles de alimentación (VDD y VSS) en la parte superior e inferior. Al tener el mismo alto, se pueden colocar una al lado de la otra en filas perfectas (Rows) sin dejar huecos.
2. Para revisar **setup** (que el reloj alcance), ¿qué corner usarías? ¿Y para **hold**? ¿Por qué?
   - Para **setup** se usa el corner **SS** (Slow-Slow), porque queremos simular el peor escenario donde los transistores son más lentos y la señal tarda más en llegar. Para **hold** se usa el corner **FF** (Fast-Fast), porque simula el peor escenario donde el dato viaja demasiado rápido y se puede adelantar al reloj.
3. El `dfrtp_1` es el flip-flop que usará el semáforo. ¿Cuántas `nand2_1` caben en su área?
   - Aproximadamente caben **5.4**, pero como no puedes tener media compuerta física, caben **5 compuertas** nand2_1 completas (Área dfrtp_1 / Área nand2_1 = 20.52 / 3.7536 = 5.46).
