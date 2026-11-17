---
title: "Configuração Inicial Obrigatória"
subtitle: "Git + VS Code + Git Bash"
section: "Parte 0 • Configuração"
series: "Git & GitHub — Do zero ao nível profissional"
author: Esron
brand: Esron Tech Books
---

# Configuração Inicial Obrigatória

> *Git + VS Code + Git Bash*

Antes de escrever uma única linha de código com Git, precisamos montar o ambiente corretamente.

Pense nisso como preparar a cozinha antes de cozinhar: se a faca não corta ou o fogão não acende, tudo vira sofrimento.

> **⚠️ Atenção:** esta configuração é obrigatória. Faça com calma uma única vez e você vai usar por anos.

---

## 01 — Instalando o Git

O Git é o programa que vai controlar as versões do seu código.

### Windows

1. Baixe em: <https://git-scm.com/download/win>
2. Durante a instalação, escolha as opções recomendadas (padrão).
3. Importante: marque **"Git from the command line and also from 3rd-party software"** — necessário para usar no VS Code.

### macOS

```bash
brew install git
```

Ou baixe o instalador oficial em <https://git-scm.com>.

### Linux (Ubuntu/Debian)

```bash
sudo apt update && sudo apt install git
```

### Verificando a instalação

Depois de instalar, rode:

```bash
git --version
```

Deve aparecer algo como `git version 2.XX.X`.

---

## 02 — Configurando sua identidade no Git

O Git precisa saber quem você é. Isso aparece em **todos** os commits.

Abra o terminal (Git Bash no Windows ou Terminal no Mac/Linux) e rode:

```bash
git config --global user.name "Seu Nome Completo"
git config --global user.email "seuemail@exemplo.com"
```

> **💡 Dica importante:** use o **mesmo e-mail** cadastrado na sua conta do GitHub. Assim seus commits aparecem automaticamente vinculados ao seu perfil.

Verifique se ficou certo:

```bash
git config --global user.name
git config --global user.email
```

---

## 03 — Instalando o Visual Studio Code

VS Code é o editor mais usado no mundo atualmente e tem integração excelente com Git.

1. Baixe em: <https://code.visualstudio.com>
2. Instale normalmente.
3. Durante a instalação, marque **todas as opções de integração** (Add to PATH, etc.).

---

## 04 — Configurando o terminal integrado do VS Code

No Windows, o Git Bash é o melhor terminal para usar com Git. Configure assim:

1. Abra o VS Code.
2. Pressione **Ctrl + Shift + P** (Command Palette).
3. Digite: `Terminal: Select Default Profile`.
4. Escolha **Git Bash**.
5. Abra o terminal integrado com **Ctrl + `** (acento grave, tecla ao lado do 1).

> **✅ Resultado:** agora seu terminal dentro do VS Code já usa Git Bash por padrão — isso facilita muito a vida.

---

## 05 — Configurações globais recomendadas do Git

Rode esses comandos uma única vez:

```bash
# Branch padrão será "main" (padrão moderno)
git config --global init.defaultBranch main

# Editor padrão para commits e rebase (abre no VS Code)
git config --global core.editor "code --wait"

# Ativa cores no terminal
git config --global color.ui auto

# Como o "git pull" junta o seu trabalho com o do GitHub quando os dois mudaram (merge)
git config --global pull.rebase false
```

> **💡 O que essa configuração faz (e o que não faz):** `init.defaultBranch` só vale para repositórios **novos**, criados com `git init`. Ela não renomeia repositórios que você já tem e **não interfere nos projetos que você clona**: o `git clone` sempre traz a branch que o servidor definiu como padrão. Para conferir, rode `git config --global --get init.defaultBranch` (deve mostrar `main`). Ela exige Git 2.28 ou mais novo.

> **💡 Para que serve o `pull.rebase`:** quando você e o GitHub (ou outro computador seu) fizeram commits diferentes, o `git pull` precisa saber como juntá-los. Sem essa configuração, ele para com `fatal: Need to specify how to reconcile divergent branches` e não faz nada. Com `false`, ele **junta os dois lados com um merge**, que é o que o livro ensina no Capítulo 6 (o editor abre para a mensagem do merge: veja como salvar e fechar na seção 01 do Capítulo 6). O erro só aparece quando os dois lados têm commits novos; se só o GitHub avançou, o `git pull` funciona de qualquer jeito. A alternativa `true` reaplica os seus commits por cima (rebase): veja o alias `pullr` no Apêndice B.

---

## 06 — Extensões essenciais do VS Code para Git

Abra o VS Code, pressione **Ctrl + Shift + X** e instale:

| Extensão | Para que serve |
|---|---|
| **GitLens** | A mais importante — mostra quem mudou cada linha, histórico, blame e muito mais |
| **GitHub Pull Requests and Issues** | Integração nativa com PRs e issues do GitHub |
| **GitHub Copilot** *(opcional)* | Assistente de código com IA |
| **Error Lens** | Exibe erros em tempo real, diretamente na linha do código |

---

## 07 — Teste final da configuração

Crie uma pasta de teste e verifique tudo:

```bash
mkdir teste-config-git
cd teste-config-git
code .
```

> **💡 Não conhece esses comandos?** O `mkdir` cria uma pasta, o `cd` entra nela e o `code .` abre o VS Code ali. Eles são explicados na próxima seção. Por ora, apenas copie.

Dentro do VS Code, abra o terminal (**Ctrl + `**) e rode:

```bash
git init
git status
```

> **✅ Configuração perfeita:** se tudo apareceu sem erro, seu ambiente está 100% configurado e pronto para aprender Git de verdade.

---

## 08 — Terminal em 10 minutos

O terminal é um jeito de dar ordens ao computador **digitando**, em vez de clicando. O Git é usado quase todo por ele, então vale conhecer o básico. Os comandos abaixo funcionam igual no **Git Bash** (Windows), no terminal do **Linux** e no do **macOS**.

### A ideia principal: você sempre está dentro de uma pasta

O terminal tem uma **pasta atual**, e quase todo comando age nela. O `pwd` (*print working directory*) mostra qual é. No Git Bash, o disco `C:` aparece como `/c/`, e o `~` é a sua pasta pessoal. Dentro de um repositório, o prompt do Git Bash mostra a branch entre parênteses, por exemplo `(main)`.

### Os 8 comandos que você vai usar

| Comando | O que faz | Exemplo |
|---|---|---|
| `pwd` | Mostra a pasta atual | `pwd` |
| `ls` | Lista os arquivos e pastas daqui | `ls` ou `ls -la` (inclui os ocultos) |
| `cd` | Entra numa pasta | `cd treino-git` |
| `cd ..` | Volta uma pasta | `cd ..` |
| `mkdir` | Cria uma pasta | `mkdir treino-git` |
| `echo "texto" > arquivo` | Cria o arquivo com esse texto, **substituindo** o que havia | `echo "# Título" > README.md` |
| `echo "texto" >> arquivo` | **Acrescenta** o texto ao final do arquivo | `echo "mais uma linha" >> README.md` |
| `cat` | Mostra o conteúdo de um arquivo | `cat README.md` |

E três atalhos que poupam muito tempo: **Tab** completa nomes de arquivos e pastas, **↑** repete o comando anterior e **Ctrl+C** cancela o que estiver rodando. O `code .` abre o VS Code na pasta atual (o ponto significa "esta pasta").

#### 🧪 Experimente agora (10 minutos)

Abra o terminal e acompanhe. Os textos depois de `#` são comentários: não precisa digitar.

```bash
pwd                                   # onde estou?
mkdir teste-terminal                  # cria uma pasta de teste
cd teste-terminal                     # entra nela
pwd                                   # agora o caminho termina em /teste-terminal
echo "primeira linha" > nota.txt      # cria o arquivo
echo "segunda linha" >> nota.txt      # ACRESCENTA ao final
cat nota.txt
```

```text
primeira linha
segunda linha
```

Agora a pegadinha mais comum: **um único `>` substitui tudo**.

```bash
echo "só esta" > nota.txt
cat nota.txt
```

```text
só esta
```

A primeira e a segunda linha sumiram, sem aviso. Por isso: `>` cria ou substitui, e `>>` acrescenta. Para terminar, volte e apague a pasta de teste:

```bash
cd ..
rm -r teste-terminal
ls
```

> **⚠️ O `rm` não tem lixeira.** O que ele apaga **não volta**, e o `rm -r` apaga uma pasta inteira com tudo dentro. Antes de apagar, rode `ls` e confira o nome. Em dúvida, não apague.

A lista completa de comandos (renomear, mover, copiar...) está na seção **Terminal** do `cheatsheet-git.md`.

---

## Resumo Rápido

*Cole na parede ou salve como referência rápida.*

| Etapa | Comando / Ação | Por quê? |
|---|---|---|
| **Instalar Git** | Baixar em git-scm.com | Programa principal |
| **Configurar identidade** | `git config --global user.name` / `user.email` | Aparece em todos os commits |
| **Instalar VS Code** | code.visualstudio.com | Melhor editor + integração com Git |
| **Terminal padrão** | Git Bash no VS Code | Facilita usar comandos Git |
| **Branch padrão** | `init.defaultBranch main` | Padrão atual do GitHub |
| **Editor padrão** | `core.editor "code --wait"` | Commits e rebase abrem no VS Code |
| **Como o pull junta mudanças** | `pull.rebase false` | Evita o erro `divergent branches` |
| **Terminal** | `pwd`, `ls`, `cd`, `mkdir`, `echo >`, `cat` | Os comandos básicos que o livro usa |

---

## Próximo passo

Crie a pasta `treino-git` no seu computador e mantenha ela aberta no VS Code. Vamos usar ela em todos os exercícios do livro.
