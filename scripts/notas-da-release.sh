#!/usr/bin/env bash
# Extrai do CHANGELOG.md a seção da versão informada (aceita v1.0.0, 1.0.0 ou 1.0).
# Uso: ./scripts/notas-da-release.sh v1.0.0
set -euo pipefail

versao="${1:?Informe a versão, por exemplo: v1.0.0}"
versao="${versao#v}"
# 1.0 vira 1.0.0, para casar com o formato do CHANGELOG
if [[ "$versao" =~ ^[0-9]+\.[0-9]+$ ]]; then versao="$versao.0"; fi

changelog="$(dirname "$0")/../CHANGELOG.md"
notas=$(awk -v v="$versao" '
  index($0, "## [" v "]") == 1 { achou = 1; next }
  achou && /^## \[/ { exit }
  achou { print }
' "$changelog")

if [ -z "$(echo "$notas" | tr -d '[:space:]')" ]; then
  echo "Versão $versao do livro. Veja o CHANGELOG.md para os detalhes."
else
  echo "$notas"
fi
