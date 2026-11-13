#!/bin/sh
# Listado compacto de un modulo entre dos direcciones: sh tools/compacto.sh f44 6000 6400
grep -v "^;\|^$\|defb\|equ" src/snatcher_$1.asm | sed 's/\t\+/ /g; s/ ;\([0-9a-f]\{4\}\)\(.*\)$/ @\1\2/' | awk -v a=$((0x$2)) -v b=$((0x$3)) '{ if (match($0,/@[0-9a-f][0-9a-f][0-9a-f][0-9a-f]/)) { x=strtonum("0x" substr($0,RSTART+1,4)); show=(x>=a && x<b) } if (show) print }'
