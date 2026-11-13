#!/bin/sh
# Rehace los listados de los modulos dados, comprueba que todo reensambla y cuenta las flojas.
# Uso: sh tools/rehaz.sh f04 f05 ...
export PATH="$PATH:/c/msys64/usr/bin"
python3 tools/explica.py --escribe "$@" > /dev/null || exit 1
make -s listado 2>&1 | grep -i "error\|aviso"
make -s verify 2>&1 | tail -1
for m in "$@"; do echo "$m $(python3 tools/densidad.py src/snatcher_$m.asm | tail -2 | head -1)"; done
