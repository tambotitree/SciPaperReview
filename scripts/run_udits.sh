#!/usr/bin/env bash
set -euo pipefail

FILE="main.tex"
: "${EQNLINT_OPTS:= -v }"

echo "Running eqnlint on $FILE"
eqnlint $EQNLINT_OPTS -f "$FILE" | tee eqnlint.log

echo "Done. See eqnlint.log"
