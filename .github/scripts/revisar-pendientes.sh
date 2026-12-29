#!/usr/bin/env bash
# Detiene la publicación si alguna página conserva una marca de pendiente.
set -uo pipefail
cd "$(dirname "$0")/../.."
grep -rnE --include='*.qmd' --include='*.yml' --include='*.html' --include='*.lua' \
  --exclude-dir=.git --exclude-dir=.github --exclude-dir=.quarto 'PENDIENTE' .
case $? in
  0) echo "Hay marcas de pendiente: no se publica."; exit 1 ;;
  1) echo "Sin marcas de pendiente." ;;
  *) echo "La revisión falló."; exit 1 ;;
esac
