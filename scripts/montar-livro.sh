#!/usr/bin/env bash
# Monta o PDF e o ePub do livro a partir dos capítulos em Markdown.
#
# Requisitos: pandoc 3.x e weasyprint (o weasyprint só é usado para o PDF).
# Uso, na raiz do repositório:  ./scripts/montar-livro.sh
# Resultado: build/livro-git-github.epub e build/livro-git-github.pdf
set -euo pipefail

cd "$(dirname "$0")/.."
mkdir -p build

# Capítulos na ordem dos nomes (00-..., 01-..., 02-... até 10-...).
capitulos=$(ls [0-9][0-9]-*.md | sort)

# O pandoc leria o bloco YAML de cada capítulo como metadado, então tiramos o
# bloco do início de cada arquivo. Os metadados do livro ficam em scripts/livro.yaml.
sem_frontmatter() {
  awk 'NR==1 && $0=="---" {fm=1; next} fm && $0=="---" {fm=0; next} !fm {print}' "$1"
}

: > build/livro.md
for arquivo in $capitulos; do
  sem_frontmatter "$arquivo" >> build/livro.md
  printf '\n\n' >> build/livro.md
done

echo "Montando o ePub..."
pandoc build/livro.md -f gfm \
  --metadata-file=scripts/livro.yaml \
  --toc --toc-depth=2 --split-level=2 \
  --epub-cover-image=capa.png \
  --css=scripts/livro-epub.css \
  -o build/livro-git-github.epub

echo "Montando o PDF..."
# O WeasyPrint ignora o atributo start das listas numeradas e reiniciaria todo passo em "1.".
# Por isso o PDF é montado em três etapas: pandoc gera o HTML, um script ajusta a numeração
# das listas e o weasyprint converte o HTML em PDF.
pandoc build/livro.md -f gfm -t html5 --standalone \
  --metadata-file=scripts/livro.yaml \
  --toc --toc-depth=2 \
  --css=scripts/livro.css \
  --include-before-body=scripts/capa.html \
  --resource-path=. \
  -o build/livro.html
python3 scripts/corrigir-listas.py build/livro.html
# --base-url: o HTML fica em build/, mas o CSS e a capa são citados a partir da raiz do repositório.
weasyprint --base-url "file://$(pwd)/" build/livro.html build/livro-git-github.pdf

echo "Pronto:"
ls -lh build/livro-git-github.epub build/livro-git-github.pdf
