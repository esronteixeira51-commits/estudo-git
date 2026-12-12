#!/usr/bin/env python3
"""Converte <ol start="N"> em um contador CSS, porque o WeasyPrint ignora o atributo start."""
import re, sys
caminho = sys.argv[1]
html = open(caminho, encoding="utf-8").read()
def trocar(m):
    n = int(m.group(1))
    return f'<ol style="counter-reset: list-item {n - 1}"{m.group(2)}>'
html, total = re.subn(r'<ol start="(\d+)"([^>]*)>', trocar, html)
open(caminho, "w", encoding="utf-8").write(html)
print(f"listas ajustadas: {total}")
