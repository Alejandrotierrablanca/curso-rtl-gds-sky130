#!/usr/bin/env bash
# =====================================================================
#  pdk_info.sh · Ficha técnica de una celda estándar de SKY130
#
#  Uso:   ./pdk_info.sh <celda> [corner]
#         ./pdk_info.sh nand2_1
#         ./pdk_info.sh sky130_fd_sc_hd__dfrtp_1 ss_100C_1v60
#
#  Lee dos vistas del PDK:
#    .lib  (libs.ref/sky130_fd_sc_hd/lib/)  -> área            (la usa síntesis)
#    .lef  (libs.ref/sky130_fd_sc_hd/lef/)  -> tamaño y pines  (los usa PnR)
#
#  Requiere haber hecho:  source ../../scripts/env.sh
#
#  TU TAREA: llenar los 3 TODO (AREA, TAMANO, PINES) con los comandos que
#  armes en la terminal siguiendo la parte 4.3 del README. Pruébalo con:
#     make celda CELDA=nand2_1
# =====================================================================
set -u

if [ $# -lt 1 ]; then
  echo "Uso: $0 <celda> [corner]      p.ej.  $0 nand2_1" >&2
  exit 1
fi
if [ -z "${SCL_DIR:-}" ]; then
  echo "ERROR: primero fija el PDK:  source ../../scripts/env.sh" >&2
  exit 1
fi

CELDA=$1
case "$CELDA" in
  sky130_fd_sc_hd__*) ;;                     # ya viene con el prefijo
  *) CELDA="sky130_fd_sc_hd__$CELDA" ;;      # nand2_1 -> sky130_fd_sc_hd__nand2_1
esac
CORNER=${2:-tt_025C_1v80}

LIB="$SCL_DIR/lib/sky130_fd_sc_hd__${CORNER}.lib"
LEF="$SCL_DIR/lef/sky130_fd_sc_hd.lef"
for f in "$LIB" "$LEF"; do
  [ -f "$f" ] || { echo "ERROR: no existe $f" >&2; exit 1; }
done
if ! grep -q "^MACRO $CELDA\$" "$LEF"; then
  echo "No encontré la celda '$CELDA'. Lista de celdas:  grep '^MACRO' \$CELLLEF | less" >&2
  exit 2
fi

# ---- Lo que vas a usar en tus comandos (ya está listo) ------------------
PATRON_LIB="cell (\"$CELDA\")"      # así empieza tu celda en el .lib
PATRON_LEF="MACRO $CELDA"           # así empieza tu celda en el .lef
BLOQUE=$(sed -n "/^MACRO $CELDA\$/,/^END $CELDA\$/p" "$LEF")   # solo el bloque de tu celda en el .lef
#!/bin/bash

# Variables extraídas del entorno
PATRON_LIB="cell (\"$CELDA\")"
PATRON_LEF="MACRO $CELDA"
BLOQUE=$(sed -n "/^MACRO $CELDA\$/,/^END $CELDA\$/p" "$LEF")

# 1. Área (TODO 1)
AREA=$(grep -A500 "$PATRON_LIB" "$LIB" | grep "area :" | head -1 | awk '{print $3}' | tr -d ';')

# 2. Tamaño (TODO 2)
TAMANO=$(grep -A8 "$PATRON_LEF" "$CELLLEF" | grep SIZE | head -1 | awk '{print $2, $4}' | tr -d ';')

# 3. Pines (TODO 3)
PINES=$(echo "$BLOQUE" | grep PIN | awk '{print $2}')

# Imprimir resultados
echo "Celda    : $CELDA"
echo "Corner   : tt_025C_1v80"
echo "Área     : $AREA µm²"
echo "Tamaño   : $TAMANO µm"
echo "Pines    : $PINES"
