<div align="center">

<img src="capa.png" alt="Git & GitHub — Do zero ao nível profissional" width="700"/>

# Git & GitHub — Do zero ao nível profissional

**Um livro completo em português, do primeiro comando ao CI/CD**

*Esron Tech Books · Gurupi, Tocantins · 2026*

</div>

---

## Sobre este projeto

Este repositório contém o material completo de um livro didático sobre Git e GitHub escrito em português brasileiro — do zero absoluto até o nível que as melhores empresas esperam de um desenvolvedor.

O objetivo não é decorar comandos. É entender o que o Git está fazendo por baixo dos panos — para que, quando algo der errado (e vai dar), você saiba o que fazer.

O conteúdo foi organizado como uma progressão natural: cada parte foi construída sobre a anterior. Quem vai estudar do zero lê na ordem. Quem já sabe o básico pode ir direto para a parte de referência rápida.

---

## Estrutura do livro

| Arquivo | Conteúdo |
|---|---|
| [`00-Historia-Git-GitHub.md`](./00-Historia-Git-GitHub.md) | A origem do Git e do GitHub — contexto histórico e por que essas ferramentas dominaram o mundo |
| [`01-prefacio.md`](./01-prefacio.md) | Prefácio — a proposta do livro |
| [`02-Como_usar_esse_livro.md`](./02-Como_usar_esse_livro.md) | Guia do leitor — como estudar e como consultar |
| [`03-Configuracao_Inicial_Obrigatoria.md`](./03-Configuracao_Inicial_Obrigatoria.md) | **Parte 0** — Git + VS Code + Git Bash: configuração do ambiente |
| [`04-Fundamentos.md`](./04-Fundamentos.md) | **Parte 1** — Primeiro repositório, commits, GitHub, .gitignore |
| [`05-Colaboracao.md`](./05-Colaboracao.md) | **Parte 2** — Branches, merge, conflitos e Pull Requests |
| [`06-Nivel_Profissional.md`](./06-Nivel_Profissional.md) | **Parte 3** — Desfazer erros, rebase, stash, reflog, cherry-pick, patches |
| [`07-Automacao_Profissionalismo_Avancado.md`](./07-Automacao_Profissionalismo_Avancado.md) | **Parte 4** — GitHub Actions, CI/CD, secrets, Branch Protection |
| [`08-Referencia_Rapida.md`](./08-Referencia_Rapida.md) | **Parte 5** — Cheat sheet, dicionário de problemas, 12 exercícios práticos |
| [`09-Apendices.md`](./09-Apendices.md) | Apêndices A–D: VS Code, aliases, recursos recomendados e soluções |
| [`10-Apendice_D_Solucoes_Detalhadas.md`](./10-Apendice_D_Solucoes_Detalhadas.md) | Soluções detalhadas dos 12 exercícios práticos |
| [`11-Laboratorio_Atualizacao_Projeto_Branch_Local.md`](./11-Laboratorio_Atualizacao_Projeto_Branch_Local.md) | **Laboratório extra** — atualizar um projeto existente com uma branch local, publicar, comparar, integrar por fast-forward e sincronizar com o GitHub |
| [`cheatsheet-git.md`](./cheatsheet-git.md) | Cheat sheet completo em formato standalone — para imprimir ou consultar rápido |

---

## O que você vai aprender

**Parte 0 — Configuração**
Instalar Git, configurar identidade, integrar com VS Code e Git Bash. Feito uma vez, usado por anos.

**Parte 1 — Fundamentos**
O ciclo básico do Git: `init`, `add`, `commit`, `push`. Mensagens profissionais com Conventional Commits. `.gitignore`. Conexão com o GitHub.

**Parte 2 — Colaboração**
Branches como linhas do tempo independentes. Merge, conflitos e como resolvê-los. Pull Requests e o GitHub Flow. Fork e contribuição em projetos open source. O laboratório extra `11-Laboratorio_Atualizacao_Projeto_Branch_Local.md` consolida o fluxo de atualização de um projeto já existente usando uma branch local.

**Parte 3 — Nível Profissional**
`git restore`, `git reset` (com analogia para entender `--soft`, `--mixed` e `--hard`), `git revert`. Stash para guardar trabalho temporário. Reflog para recuperar o que parecia perdido. Interactive rebase, cherry-pick e patches.

**Parte 4 — Automação**
GitHub Actions na prática: workflows em YAML, CI com testes automáticos, deploy contínuo. Secrets, Branch Protection Rules, Dependabot, CODEOWNERS.

**Parte 5 — Referência Rápida**
Cheat sheet completo por categoria. Dicionário de problemas com soluções diretas. 12 exercícios práticos com enunciados separados das soluções.

---

## Como usar

**Estudando do zero:** leia na ordem, de `00` até `11`. Faça os exercícios antes de ver as soluções. Cada capítulo tem blocos `🧪 Experimente agora` — não pule. O Git só entra na cabeça quando as mãos trabalham.

**Consultando rápido:** vá direto para [`cheatsheet-git.md`](./cheatsheet-git.md) ou para a seção de dicionário de problemas em [`08-Referencia_Rapida.md`](./08-Referencia_Rapida.md).

**Travou num exercício:** tente por pelo menos 15 minutos antes de abrir [`10-Apendice_D_Solucoes_Detalhadas.md`](./10-Apendice_D_Solucoes_Detalhadas.md). Ler a solução sem tentar não ensina nada.

---

## Pré-requisitos

- Nenhum. O livro começa do zero absoluto.
- Computador com Windows, macOS ou Linux.
- Vontade de abrir o terminal e testar cada comando.

---

## Como gerar o PDF e o ePub

O PDF e o ePub são montados a partir dos capítulos em Markdown, na ordem dos nomes dos arquivos (`00-...` até `10-...`).

**Requisitos:** `pandoc` 3.x, `weasyprint` (só para o PDF), `python3` e as fontes DejaVu e Noto Color Emoji (esta última desenha os emojis do livro).

```bash
./scripts/montar-livro.sh
```

Os arquivos saem em `build/` (pasta ignorada pelo Git): `livro-git-github.epub` e `livro-git-github.pdf`.

### Como publicar uma release

O workflow `.github/workflows/release.yml` monta o PDF e o ePub e cria a release sozinho. Siga esta ordem:

1. No `CHANGELOG.md`, troque `a definir (data da release)` pela data de hoje e faça o merge na `main`.
2. **Teste sem publicar:** no GitHub, abra a aba **Actions**, escolha **Montar o livro e publicar a release** e clique em **Run workflow**. Rodado desse jeito, ele só guarda o PDF e o ePub como artefatos: baixe-os e confira.
3. Se estiver tudo certo, crie a tag a partir da `main`:

```bash
git switch main
git pull
git tag -a v1.0.0 -m "Versão 1.0.0"
git push origin v1.0.0
```

O push da tag dispara o workflow, que cria a release com o PDF, o ePub e as notas tiradas do `CHANGELOG.md`.

---

## Licença

Este livro é licenciado sob a **Creative Commons Atribuição-NãoComercial-CompartilhaIgual 4.0 Internacional** ([CC BY-NC-SA 4.0](https://creativecommons.org/licenses/by-nc-sa/4.0/)). Em resumo (o texto completo da licença, que é o que vale, está no arquivo [`LICENSE`](./LICENSE)), você pode:

- **Copiar e redistribuir** o material, em qualquer formato;
- **Adaptar** o material: traduzir, resumir, criar a partir dele.

Desde que:

- **Atribuição:** dê o crédito apropriado (por exemplo, "Git & GitHub — Do zero ao nível profissional, de Esron, Esron Tech Books") e indique se fez mudanças;
- **Não comercial:** não use o material para fins comerciais;
- **Compartilha igual:** se adaptar, distribua a sua versão sob a mesma licença.

---

<div align="center">

*Feito com cuidado em Gurupi, Tocantins.*

*— Esron*

</div>
