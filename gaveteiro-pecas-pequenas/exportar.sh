#!/usr/bin/env bash
# Gera todos os STLs do gaveteiro em ./stl
# Uso: ./exportar.sh
set -euo pipefail

cd "$(dirname "$0")"
OUT=stl
mkdir -p "$OUT"

for p in luva gaveta divisoria tampa; do
  echo ">> $p"
  openscad -o "$OUT/$p.stl" -D "peca=\"$p\"" gaveteiro.scad
done

echo ">> montagem (conferencia)"
openscad -o "$OUT/montagem.stl" gaveteiro.scad

echo "pronto: $OUT/"
