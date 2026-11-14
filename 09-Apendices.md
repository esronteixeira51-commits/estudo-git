---
title: "Apêndices"
subtitle: "Material de referência complementar"
section: "Apêndices A–D"
series: "Git & GitHub — Do zero ao nível profissional"
author: Esron
brand: Esron Tech Books
appendices:
  - "Apêndice A — Configurações Recomendadas do VS Code para Git"
  - "Apêndice B — Aliases Úteis para o Dia a Dia"
  - "Apêndice C — Recursos Recomendados para Continuar Aprendendo"
  - "Apêndice D — Soluções Detalhadas dos Exercícios Práticos"
---

# Apêndices

> *Material de referência complementar*

---

## Apêndice A — Configurações Recomendadas do VS Code para Git

Estas configurações vão tornar sua experiência com Git no VS Code muito mais agradável e produtiva. Faça uma vez e esqueça — elas ficam ativas em todos os projetos.

### 01 — Configurações essenciais: settings.json

Pressione **Ctrl + Shift + P**, digite **"Settings (JSON)"** e adicione ou altere:

```json
{
  "git.enableSmartCommit": false,
  "git.autofetch": true,
  "git.confirmSync": false,
  "git.allowForcePush": false,
  "git.branchProtection": ["main", "master"],
  "terminal.integrated.defaultProfile.windows": "Git Bash",
  "terminal.integrated.defaultProfile.linux": "bash",
  "terminal.integrated.defaultProfile.osx": "zsh",
  "gitlens.plusFeatures.enabled": false,
  "gitlens.showWelcomeOnInstall": false
}
```

#### O que cada configuração faz

| Configuração | Valor | O que faz |
|---|---|---|
| `git.enableSmartCommit` | `false` | Com `true`, o botão Commit leva **todas** as mudanças quando nada está em staging. Deixe `false` enquanto aprende: assim você escolhe o que entra em cada commit (Capítulo 2) |
| `git.autofetch` | `true` | Busca novidades do GitHub a cada 3 minutos, mais ou menos. Só baixa informações, não altera os seus arquivos |
| `git.confirmSync` | `false` | O botão **Sync** faz `pull` e `push` de uma vez. Com `false`, o VS Code não pede confirmação antes. Se preferir ver o aviso, use `true` |
| `git.allowForcePush` | `false` | Controla se o VS Code oferece o force push na interface. `false` é o padrão e o mais seguro |
| `git.branchProtection` | `["main", "master"]` | Avisa antes de commitar direto nessas branches pelo painel do VS Code. Não vale para commits feitos no terminal |
| `terminal.integrated.defaultProfile.*` | por sistema | O terminal integrado já abre no Git Bash (Windows), bash (Linux) ou zsh (macOS) |
| `gitlens.*` | `false` | Esconde as funcionalidades pagas do GitLens e a tela de boas-vindas |

> **💡 Exemplo real:** você editou `index.html`, que é a mudança que queria commitar, e deixou um `console.log("teste")` em `app.js`, só para depurar. Com `enableSmartCommit` em `true` e nada em staging, clicar em Commit leva **os dois arquivos** para o mesmo commit, sem perguntar. Com `false`, o VS Code avisa que não há nada em staging e você escolhe o que adicionar.

> **⚠️ Sobre o force push:** ele só aparece na interface do VS Code com `allowForcePush` em `true`. O livro ensina a evitá-lo (Capítulo 12) e, quando for realmente necessário, a usar `git push --force-with-lease` **no terminal** (Capítulo 10), o que funciona independentemente dessa configuração.

> **💡 Sobre o aviso de branch protegida:** nos primeiros capítulos você ainda commita na `main` do projeto de treino. Se o VS Code avisar, é esperado: a partir da Parte 2, você vai trabalhar em branches.

### 02 — Extensões essenciais

Instale todas pelo painel de extensões (**Ctrl + Shift + X**):

| Extensão | Para que serve |
|---|---|
| **GitLens** | Histórico, blame, autores por linha — a mais importante |
| **GitHub Pull Requests and Issues** | Gerenciar PRs e issues sem sair do VS Code |
| **Error Lens** | Exibe erros e avisos inline, ao lado do código |
| **Prettier** | Formatação automática de código ao salvar |
| **ESLint** | Verificação de qualidade e estilo do JavaScript |
| **Markdown All in One** | Preview, shortcuts e edição aprimorada de Markdown |
| **GitHub Copilot** *(opcional)* | Assistente de código com IA |

### 03 — Atalhos úteis no VS Code

| Atalho | O que faz |
|---|---|
| **Ctrl + Shift + G** | Abre o painel Source Control (Git) |
| **Ctrl + Enter** | Commit rápido: com o cursor na caixa de mensagem do Source Control, commita o que está em staging |
| **Alt + Click** (numa linha) | Ver histórico completo daquela linha (GitLens) |
| **Ctrl + Shift + P** | Command Palette — acesso a todos os comandos |
| **Ctrl + `** | Abre o terminal integrado |

---

## Apêndice B — Aliases Úteis para o Dia a Dia

Aliases são atalhos para comandos Git longos. Configure uma vez e ganhe velocidade todos os dias.

### 01 — Configurando os aliases

Abra o arquivo de configuração global do Git:

```bash
git config --global --edit
```

Cole o bloco abaixo dentro da seção `[alias]` (ou crie a seção se não existir):

```ini
[alias]
    st      = status
    co      = checkout
    br      = branch
    sw      = switch
    ci      = commit
    cm      = commit -m
    ca      = commit --amend
    caa     = commit --amend --no-edit
    lg      = log --oneline --graph --all
    lgg     = log --oneline --graph --decorate --all
    dw      = diff --color-words
    undo    = reset HEAD^ --mixed
    unstage = reset HEAD --
    last    = log -1 HEAD --stat
    save    = stash push -m
    pop     = stash pop
    pub     = push -u origin HEAD
    pullr   = pull --rebase
    remotes = remote -v
    who     = shortlog -s -n --all
```

### 02 — Tabela de referência dos aliases

| Alias | Equivale a | Quando usar |
|---|---|---|
| `git st` | `git status` | Verificar estado do repositório |
| `git sw` | `git switch` | Trocar de branch |
| `git cm` | `git commit -m` | Commit com mensagem |
| `git ca` | `git commit --amend` | Corrigir último commit |
| `git caa` | `git commit --amend --no-edit` | Adicionar arquivo ao último commit |
| `git lg` | `git log --oneline --graph --all` | Ver histórico visual de branches |
| `git dw` | `git diff --color-words` | Ver o diff palavra por palavra, em vez de linha por linha |
| `git undo` | `git reset HEAD^ --mixed` | Desfazer último commit, mantendo as mudanças nos arquivos (não funciona no primeiro commit do projeto) |
| `git unstage` | `git reset HEAD --` | Tirar arquivo do staging |
| `git save` | `git stash push -m` | Guardar trabalho com nome |
| `git pop` | `git stash pop` | Recuperar último stash |
| `git pub` | `git push -u origin HEAD` | Primeiro push da branch atual |
| `git pullr` | `git pull --rebase` | Pull sem criar merge commit |
| `git who` | `git shortlog -s -n --all` | Ver quem mais commitou |

> **⚠️ Duas regras para criar seus próprios aliases:**
>
> 1. **Não dê a um alias o nome de um comando do Git** (`diff`, `log`, `status`...). O Git ignora esses aliases: `diff = diff --color-words` simplesmente não faz nada, e você continua com o `git diff` normal. Por isso o alias deste apêndice se chama `dw`.
> 2. **Evite aliases para comandos destrutivos**, como `reset --hard`. Digitar o comando por extenso dá um segundo para pensar, e um alias curto facilita apagar trabalho por engano (Capítulo 8).

---

## Apêndice C — Recursos Recomendados para Continuar Aprendendo

O Git é uma ferramenta com décadas de profundidade. O que está neste livro é o suficiente para trabalhar com excelência — mas se quiser ir além, aqui estão os melhores recursos.

### Documentação oficial

| Recurso | URL |
|---|---|
| **Git Documentation** | https://git-scm.com/doc |
| **Pro Git** *(gratuito, em português)* | https://git-scm.com/book/pt-br |
| **GitHub Docs** | https://docs.github.com |

### Cursos e conteúdo em português

| Recurso | Descrição |
|---|---|
| **Apostilas Fases 1 a 4** | Material base que originou este livro |
| **Canal Gustavo Guanabara** | Git e GitHub no YouTube — linguagem acessível |
| **Rocketseat** | Trilha de Git integrada ao ecossistema Node/React |

### Prática real

| Recurso | Descrição |
|---|---|
| **Issues "good first issue"** | Contribua em projetos open source desde o início (veja o Exercício 12) |
| **Seus próprios projetos** | Version desde o primeiro commit — sem exceção |
| **Desafios no GitHub** | Explore repositórios de exercícios e katas |

### Ferramentas avançadas para explorar

| Ferramenta | Para que serve |
|---|---|
| **GitHub CLI (`gh`)** | Gerenciar o GitHub inteiramente pelo terminal |
| **GitKraken ou Sourcetree** | Interface gráfica para visualizar branches e histórico |
| **Conventional Commits + Commitizen** | Automatizar e padronizar mensagens de commit |
| **Husky + lint-staged** | Executar verificações automáticas antes de cada commit |

### Livros recomendados

| Livro | Descrição |
|---|---|
| **Pro Git — Scott Chacon** | A referência definitiva. Gratuito online. |
| **Git Pocket Guide — R. Silverman** | Referência compacta para consulta rápida |

---

## Apêndice D — Soluções Detalhadas dos Exercícios Práticos

> As soluções completas e detalhadas dos 12 exercícios práticos estão no arquivo **`10-Apendice_D_Solucoes_Detalhadas.md`**.
>
> Lá você encontra, para cada exercício: situação, objetivo, passo a passo comentado, resultado esperado e lição aprendida.

---

*Fim dos Apêndices*

*Git & GitHub: Do zero ao nível profissional · Esron · 2026*
