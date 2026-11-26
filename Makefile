# Snatcher (Konami, 1988, MSX2 + cartucho de sonido) - desensamblado de los tres discos
#
# El orden de las cosas: cortar los discos en ficheros (tabla del cargador, 0xC6CC)
# -> sacar los modulos de codigo (tools/modulos.py) -> trazar el flujo de todos a la
# vez, cruzando las llamadas de uno a otro (tools/cruce.py) -> generar el listado de
# cada modulo -> comprobar que cada uno vuelve a dar sus bytes y que con ellos salen
# los tres discos enteros (sha1).
#
# Los discos no se distribuyen. Hacen falta en la raiz como snatcher1.dsk,
# snatcher2.dsk y snatcher3.dsk; `make comprueba` verifica los sha1.

SRC      = src
WORK     = work
TITULO   = SNATCHER - Konami (1988) - MSX2 + cartucho de sonido - tres discos de 720 KB

MODULOS  = f00 f01 f02 f03 f04 f05 f06 f0B f46 f0D f08 f09 f07 f0C f45 f0A f44

# Donde se ejecuta cada modulo: la misma tabla que `python3 tools/modulos.py lista`
# (un test lo comprueba); copiada aqui para no lanzar python 17 veces.
ORG_f00 = 0xC000
ORG_f01 = 0xC000
ORG_f02 = 0xC000
ORG_f03 = 0xB000
ORG_f04 = 0xC000
ORG_f05 = 0x4000
ORG_f06 = 0x8000
ORG_f0B = 0xD200
ORG_f46 = 0x8000
ORG_f0D = 0x8000
ORG_f08 = 0x7000
ORG_f09 = 0x7000
ORG_f07 = 0x9000
ORG_f0C = 0x9400
ORG_f45 = 0x9400
ORG_f0A = 0x8000
ORG_f44 = 0x6000
ORG      = $(ORG_$(1))

all: listado verify test

comprueba:
	@sha1sum -c tools/discos.sha1

# Los ficheros de la tabla del cargador, uno por fichero (para mirarlos).
ficheros:
	python3 tools/disco.py corta $(WORK)/f

# El trazado de todos los modulos a la vez (cada uno da entradas a los otros).
# cruce.py corta antes los modulos de los discos (tools/modulos.py corta): de ahi
# salen work/*.bin y work/*.trace.json, que es lo que piden los listados. Sin esta
# regla, `make` desde un clon limpio paraba sin saber hacer work/f00.trace.json
# (lo encontro FX, 2026-11).
trace: $(WORK)/.trazado
$(WORK)/.trazado: tools/cruce.py tools/modulos.py tools/z80trace.py tools/disco.py \
                  $(wildcard $(SRC)/*.nocode) $(wildcard $(SRC)/*.entries) \
                  snatcher1.dsk snatcher2.dsk snatcher3.dsk
	python3 tools/cruce.py
	@touch $@
$(foreach m,$(MODULOS),$(WORK)/$(m).trace.json $(WORK)/$(m).bin): $(WORK)/.trazado ;

huecos:
	@python3 tools/huecos.py --min 4

define REGLA_LISTADO
$(SRC)/snatcher_$(1).asm: $(WORK)/$(1).trace.json $(SRC)/$(1).notes tools/mkasm.py
	python3 tools/mkasm.py $(WORK)/$(1).bin $(call ORG,$(1)) $(WORK)/$(1).trace.json \
	        $(SRC)/$(1).notes $(WORK)/msx.sym $(SRC)/snatcher_$(1).asm \
	        "$(TITULO) - $(1) (se ejecuta en $(call ORG,$(1)))"
endef
$(foreach m,$(MODULOS),$(eval $(call REGLA_LISTADO,$(m))))

listado: $(foreach m,$(MODULOS),$(SRC)/snatcher_$(m).asm)

# La prueba que decide si el desensamblado es fiable: cada modulo reensambla a sus
# bytes, y con ellos salen los tres discos enteros (sha1).
verify:
	@for m in $(MODULOS); do \
	  sh tools/verify_build.sh $(SRC)/snatcher_$$m.asm $(WORK)/$$m.bin \
	     `python3 tools/modulos.py org $$m` $(WORK)/$$m.out.bin > $(WORK)/verify_$$m.log 2>&1 \
	     || { cat $(WORK)/verify_$$m.log; exit 1; }; \
	done
	@echo "OK: los $(words $(MODULOS)) modulos reensamblan byte a byte"
	@python3 tools/rehace_dsk.py $(WORK)

sanity:
	@for m in $(MODULOS); do \
	  python3 tools/check_trace.py $(WORK)/$$m.trace.json $(SRC)/$$m.nocode | tail -1 || exit 1; \
	done

densidad:
	@for m in $(MODULOS); do \
	  echo "-- $$m"; python3 tools/densidad.py $(SRC)/snatcher_$$m.asm | tail -2; \
	done

test:
	@python3 -m unittest discover -s tests -v

clean:
	rm -f $(WORK)/.trazado $(WORK)/*.trace.json $(WORK)/*.blocks $(WORK)/*.out.bin $(WORK)/verify_*.log \
	      $(WORK)/reensamblado*.dsk $(WORK)/pasmo.err

# LA WEB. Los dibujos los pinta el motor ejecutado desde los discos (tools/dibujos.py, uno por
# disco: unos 15 minutos cada uno); el mapa sale del guion (tools/mapa_web.py); las paginas .md
# las convierte Jekyll (tools/jekyll.py escribe su configuracion y plantillas); la portada la monta
# make_web.py con lo de tools/contenido_web.py.
JEKYLL ?= C:/msys64/mingw64/bin/ruby C:/msys64/mingw64/bin/jekyll
dibujos:
	python3 tools/dibujos.py 1
	python3 tools/dibujos.py 2
	python3 tools/dibujos.py 3

mapa:
	python3 tools/mapa_web.py
	python3 tools/musica_web.py

# las musicas: medirlas (tools/musicas.py mide, unos minutos cada una) y sintetizar los MP3
musica:
	python3 tools/musicas.py mide
	python3 tools/musica_web.py mp3

web: mapa
	python3 tools/jekyll.py docs
	python3 tools/make_web.py docs/imagenes docs/index.html en
	python3 tools/make_web.py docs/imagenes docs/es/index.html es
	rm -rf $(WORK)/_site
	$(JEKYLL) build -s docs -d $(WORK)/_site
	python3 tools/check_enlaces.py $(WORK)/_site

.PHONY: all comprueba ficheros trace huecos listado verify sanity densidad test clean dibujos mapa musica web
