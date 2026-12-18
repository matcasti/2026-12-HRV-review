#!/usr/bin/env bash
# render.sh -- verificacion de datos y render completo del libro.
set -euo pipefail
cd "$(dirname "$0")/.."

echo "==> Verificando integridad de los datos"
Rscript scripts/check-data.R

echo "==> Renderizando el libro"
quarto render

echo "==> Listo. Salida en _output/"
