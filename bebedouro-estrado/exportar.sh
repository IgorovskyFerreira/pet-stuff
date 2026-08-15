#!/usr/bin/env bash
# Gera todos os STLs do estrado em ./stl
# Uso: ./exportar.sh
set -euo pipefail

cd "$(dirname "$0")"
OUT=stl
mkdir -p "$OUT"

# le o fatiamento direto do modelo, em vez de fixar aqui
ECHOFILE=$(mktemp --suffix=.echo)
trap 'rm -f "$ECHOFILE"' EXIT
openscad -o "$ECHOFILE" estrado.scad >/dev/null 2>&1
GRID=$(sed -n 's/.*ladrilhos = \([0-9]*\) x \([0-9]*\) .*/\1 \2/p' "$ECHOFILE")
[ -n "$GRID" ] || { echo "erro: nao consegui ler o fatiamento do estrado.scad" >&2; exit 1; }
COLS=${GRID% *}
ROWS=${GRID#* }
echo "fatiamento: ${COLS} colunas x ${ROWS} linhas"

for i in $(seq 0 $((COLS - 1))); do
  for j in $(seq 0 $((ROWS - 1))); do
    echo ">> ladrilho ${i}${j}"
    openscad -o "$OUT/ladrilho_${i}${j}.stl" \
      -D 'peca="ladrilho"' -D "lad_i=$i" -D "lad_j=$j" estrado.scad
  done
done

echo ">> chavetas"
openscad -o "$OUT/placa_chavetas.stl" -D 'peca="placa_chavetas"' estrado.scad

echo ">> cantoneira"
openscad -o "$OUT/cantoneira.stl" -D 'peca="cantoneira"' estrado.scad

echo ">> montagem (conferencia)"
openscad -o "$OUT/montagem.stl" estrado.scad

echo "pronto: $OUT/"
