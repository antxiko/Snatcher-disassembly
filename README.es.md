# Snatcher - desensamblado

*(Also [in English](README.md).)*

El desensamblado de **Snatcher** (スナッチャー; Konami, 1988) para MSX2: una aventura de detectives en tres discos
de 720 KB, con un cartucho de sonido SCC+ de 64 KB de RAM y sin ROM.

- **Los 4.320 sectores de los tres discos tienen dueño**: 71 ficheros, de la tabla del propio cargador.
- Los **17 módulos** de código se reensamblan byte a byte y con ellos salen **los tres discos enteros**
  (`make verify`, sha1). 35.104 bytes de código; el 42,1 % del listado comentado y ninguna rutina floja.
- El guion entero, leído de los discos: **251 escenas** en un mapa (con spoilers), con la opción de menú que lleva
  de una a otra; y todo el texto, en `textos/`.
- **154 dibujos** pintados por el propio motor, ejecutado desde los discos (`tools/dibujos.py`); uno, cotejado con
  openMSX: 0 bytes distintos.

## Las páginas

- [El juego](docs/es/EL-JUEGO.md) (sin spoilers) · [El mapa](docs/es/EL-MAPA.md) (spoilers) ·
  [Los textos](docs/es/LOS-TEXTOS.md)
- [Curiosidades](docs/es/CURIOSIDADES.md)
- [Por dentro](docs/es/POR-DENTRO.md)

## Reproducirlo

Las imágenes de los discos no se distribuyen. Pon las tuyas en la raíz como `snatcher1.dsk`, `snatcher2.dsk` y
`snatcher3.dsk` (sha1 en `tools/discos.sha1`) y ejecuta `make`. El detalle, en [Por dentro](docs/es/POR-DENTRO.md).

## Gracias

A **FX** (Félix Espina), que usó este desensamblado para traducir el juego al castellano y pasarlo a ROM, y
mandó lo que encontró por el camino: `make` no funcionaba desde un clon limpio, al guion le faltaban órdenes
(0x23, 0x33, 0x3D, 0x7F), algunas páginas de texto se cortaban mal y había restos que no son texto. Está
arreglado y comprobado, y sus notas comprobadas están en [Curiosidades](docs/es/CURIOSIDADES.md).

## Legal

El juego es de Konami y de sus titulares. La licencia de `LICENSE` cubre solo las herramientas, los comentarios,
el análisis y la documentación de aquí.
