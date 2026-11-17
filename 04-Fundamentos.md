---
title: "Fundamentos"
subtitle: "Nível Iniciante"
section: "Parte 1"
series: "Git & GitHub — Do zero ao nível profissional"
author: Esron
brand: Esron Tech Books
chapters:
  - "Capítulo 1 — Entendendo Git e GitHub"
  - "Capítulo 2 — Seu Primeiro Repositório"
  - "Capítulo 3 — Conectando ao GitHub"
  - "Capítulo 4 — Commits Profissionais e .gitignore"
---

# Parte 1 — Fundamentos

> *Nível Iniciante*

Bem-vindo à base de tudo.

Nesta parte você vai aprender a andar com Git antes de correr. Não vamos decorar 50 comandos de uma vez. Vamos entender o que realmente está acontecendo por trás dos comandos mais importantes.

Pense no Git como um caderno de anotações superpoderoso para o seu código:

- Ele guarda todas as versões do seu projeto.
- Ele permite voltar no tempo quando você estraga algo.
- Ele ajuda você a trabalhar sozinho ou com outras pessoas sem bagunça.

Vamos construir isso passo a passo, de forma sólida.

---

## Capítulo 1 — Entendendo Git e GitHub

Imagine que você está escrevendo um livro. Você escreve um capítulo, gosta, mas depois muda algumas partes. Depois muda de novo. Depois percebe que a primeira versão estava melhor. O que você faz?

Sem controle de versão, você fica salvando arquivos como:

```
livro-final.docx
livro-final-v2.docx
livro-final-v2-corrigido.docx
livro-final-mesmo-agora-v3.docx
```

Isso vira uma bagunça rapidamente.

> **Git resolve exatamente esse problema.** Ele é um sistema que registra automaticamente todas as mudanças do seu código, guarda cada versão e permite voltar para qualquer ponto anterior com um simples comando.

### 01 — Git vs. GitHub: a diferença simples

**Git** é o programa que roda no seu computador e controla versões localmente.

**GitHub** é como uma nuvem onde você guarda esse caderno. Ele permite:

- Mostrar seu código para outras pessoas (portfólio)
- Trabalhar em equipe sem pisar no pé de ninguém
- Fazer backup automático do seu projeto

Você pode usar Git sem GitHub, mas quase ninguém faz isso hoje. Juntos, eles formam a ferramenta mais usada no mundo profissional de desenvolvimento.

### 02 — Por que isso é importante?

> **💼 Mercado de trabalho:** quase 95% dos desenvolvedores usam o Git como controle de versão principal, segundo a pesquisa Stack Overflow Developer Survey de 2022. Saber usar bem é o que separa quem "sabe programar" de quem "sabe trabalhar em equipe".

---

## Capítulo 2 — Seu Primeiro Repositório

Vamos colocar a mão na massa. Abra o VS Code, crie uma pasta chamada `treino-git` e abra o terminal integrado (**Ctrl + `**).

Ao longo do livro, essa pasta vira o seu **cartão de visita**: um site de uma página que você vai construir, versionar e, na Parte 4, publicar na internet.

> **🖥️ O terminal ainda é novidade?** Faça antes a seção 08 da Parte 0, "Terminal em 10 minutos". Ela leva uns 10 minutos e explica cada comando que aparece aqui.

### 01 — Criando o repositório

```bash
# 1. Crie a pasta e entre nela
mkdir treino-git
cd treino-git

# 2. Inicialize o Git neste projeto
git init
```

> **O que aconteceu?** O Git criou uma pasta oculta chamada `.git` dentro do seu projeto. É lá que ele guarda todo o histórico de versões. Você nunca precisa mexer nessa pasta — o Git cuida dela automaticamente.

### 02 — Criando arquivos e verificando o status

O site usa apenas HTML e CSS, sem nada para instalar: o foco aqui é o Git, e o site é o projeto que você vai versionar.

Primeiro, crie o `README.md` pelo terminal:

```bash
echo "# Meu Cartão de Visita" > README.md
```

Agora, no VS Code, crie um arquivo chamado `index.html` (**File → New File**), cole o conteúdo abaixo e salve com `Ctrl+S`:

```html
<!DOCTYPE html>
<html lang="pt-BR">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Meu cartão de visita</title>
</head>
<body>
  <header>
    <h1>Seu Nome</h1>
    <p>Estudando Git e GitHub</p>
    <nav><a href="#inicio">Início</a></nav>
  </header>
  <main id="inicio">
    <h2>Olá, mundo!</h2>
    <p>Este é o meu primeiro projeto com Git.</p>
  </main>
  <footer>
    <p>Feito com Git e GitHub</p>
  </footer>
</body>
</html>
```

De volta ao terminal:

```bash
git status
```

Você vai ver os arquivos marcados como **untracked** — o Git os enxerga, mas ainda não os controla. A saída é parecida com esta (os nomes dos arquivos são os seus):

```text
On branch main

No commits yet

Untracked files:
  (use "git add <file>..." to include in what will be committed)
	README.md
	index.html

nothing added to commit but untracked files present (use "git add" to track)
```

> **🌐 Sobre o idioma:** as mensagens do Git aparecem no idioma do seu sistema. Se o seu Git estiver em português, o texto vem traduzido, com a mesma estrutura. Neste livro mostramos em inglês, que é o que você encontra em tutoriais e fóruns quando pesquisa um erro.

### 03 — Staging e primeiro commit

**Adicionando arquivos ao staging:**

```bash
git add .
git status
```

Agora os arquivos estão na área de preparação (staging area). É como se você tivesse colocado os ingredientes na mesa antes de cozinhar. Repare que o `git status` mudou: os arquivos saíram de "Untracked files" e entraram em "Changes to be committed":

```text
On branch main

No commits yet

Changes to be committed:
  (use "git rm --cached <file>..." to unstage)
	new file:   README.md
	new file:   index.html
```

**Fazendo o primeiro commit:**

```bash
git commit -m "feat: estrutura inicial do projeto"
```

O Git confirma o commit com uma saída assim (o código entre colchetes muda no seu repositório):

```text
[main (root-commit) 05872cb] feat: estrutura inicial do projeto
 2 files changed, 23 insertions(+)
 create mode 100644 README.md
 create mode 100644 index.html
```

> **💡 Por que `feat:`?** É o padrão de mensagens que você vai conhecer no Capítulo 4. Por enquanto, apenas copie.

> **O que é um commit?** Um commit é uma fotografia do seu projeto naquele momento. Cada commit fica salvo no histórico para sempre — você pode voltar para qualquer um deles quando quiser.

**Veja o histórico:**

```bash
git log --oneline
```

```text
05872cb feat: estrutura inicial do projeto
```

O código curto à esquerda (o **hash**) identifica o commit. Ele é diferente no seu repositório, e cada novo commit ganha uma linha acima da anterior.

### 04 — O ciclo de vida do Git

Entenda este diagrama e o resto do Git fica muito mais fácil:

```
Working Directory  →  git add  →  Staging Area  →  git commit  →  Repositório Local
  (onde você edita)                (preparando)                    (salvo no histórico)
```

> **💡 Dica:** sempre que fizer mudanças, o ciclo é o mesmo: editar no Working Directory → `git add` → `git commit`. Simples assim.

---

## Capítulo 3 — Conectando ao GitHub

Ter o projeto só no seu computador é bom, mas não é suficiente. Vamos colocar ele na nuvem.

### 01 — Criando o repositório no GitHub

Faça no navegador:

1. Acesse github.com e faça login.
2. Clique em **New repository**.
3. Dê o nome **treino-git**.
4. Em **Visibility**, escolha **Public**.
5. **Não** marque "Add a README file".
6. Clique em **Create repository**.

> **🌐 Por que público?** O cartão de visita foi feito para ser visto, e na Parte 4 você vai publicá-lo na internet com o GitHub Pages. Em contas gratuitas, o Pages e as regras de proteção de branch só funcionam em repositórios públicos (quem tem plano pago pode usar um privado). Como tudo o que você enviar fica visível para qualquer pessoa, **nunca** commite senhas, tokens ou dados pessoais. Por ora, o projeto só tem o `README.md` e o `index.html`.

Copie a URL do repositório gerada pelo GitHub (formato: `https://github.com/SEU-USUARIO/treino-git.git`).

> **⚠️ Por que sem README?** Se o GitHub criar o README e você já tiver commits locais, os dois lados passam a ter históricos independentes. O primeiro `git push` é rejeitado (`! [rejected] main -> main (fetch first)`), o `git pull` recusa com `fatal: refusing to merge unrelated histories` (se você ainda não configurou o `pull.rebase` da Parte 0, ele antes reclama de `divergent branches`). Repositório vazio no GitHub evita o problema. Se já aconteceu, veja o Capítulo 10.

### 02 — Conectando e enviando o código

```bash
# Conectar seu projeto local ao GitHub
git remote add origin https://github.com/SEU-USUARIO/treino-git.git

# Garantir que o branch principal se chama "main"
git branch -M main

# Enviar o código para o GitHub
git push -u origin main
```

#### Na primeira vez, o GitHub pede que você prove quem é

Desde agosto de 2021, o GitHub **não aceita mais a senha da sua conta** no terminal. Se o `git push` abrir uma janela de login, pedir usuário e senha ou falhar com `Authentication failed`, escolha **uma** destas formas de autenticar:

| Opção | Indicada para | Esforço |
|---|---|---|
| **A. Login pelo navegador** | Windows, com o Git instalado como na Parte 0 | Nenhum: já vem pronto |
| **B. GitHub CLI** (`gh auth login`) | Linux e macOS (funciona também no Windows) | Baixo |
| **C. Chave SSH** | Quem quer configurar uma vez e nunca mais digitar login | Médio |
| **D. Token de acesso (PAT)** | Plano B, quando as outras não funcionam | Médio |

**A) Login pelo navegador (Windows).** O instalador do Git para Windows inclui o *Git Credential Manager*. Rode `git push -u origin main`: uma janela se abre, escolha a opção de entrar pelo navegador, autorize no GitHub e volte ao terminal. A credencial fica guardada no Windows e você não repete isso. Se um dia o push falhar depois de você trocar de conta ou de senha, apague a entrada antiga do GitHub em **Painel de Controle → Contas de Usuário → Gerenciador de Credenciais → Credenciais do Windows** e faça o login de novo.

**B) GitHub CLI.** Instale a GitHub CLI (cli.github.com) e rode:

```bash
gh auth login
```

Responda: **GitHub.com**, protocolo **HTTPS**, `Y` na pergunta *Authenticate Git with your GitHub credentials?* e entre pelo navegador. Para conferir, use `gh auth status`. Depois disso, o `git push -u origin main` funciona sem pedir nada.

**C) Chave SSH.** Você cria um par de chaves, entrega a parte pública ao GitHub e guarda a privada no seu computador:

```bash
ssh-keygen -t ed25519 -C "seu-email@exemplo.com"   # Enter para aceitar o local padrão; a senha da chave é opcional
cat ~/.ssh/id_ed25519.pub                           # copie tudo, de "ssh-ed25519" até o e-mail
```

No GitHub: foto do perfil → **Settings** → **SSH and GPG keys** → **New SSH key**, cole a chave e clique em **Add SSH key**. Teste a conexão:

```bash
ssh -T git@github.com
# Hi SEU-USUARIO! You've successfully authenticated, but GitHub does not provide shell access.
```

Na primeira vez, o SSH pergunta `Are you sure you want to continue connecting (yes/no)?`. Digite `yes`. Por fim, troque a URL do remote para o formato SSH e envie:

```bash
git remote set-url origin git@github.com:SEU-USUARIO/treino-git.git
git remote -v                  # confira: as duas linhas devem começar com git@github.com
git push -u origin main
```

> **🔒 Nunca compartilhe o arquivo `id_ed25519`** (o que não termina em `.pub`). Ele é a sua chave privada. Só o `.pub` vai para o GitHub.

**D) Token de acesso (PAT).** No GitHub: **Settings → Developer settings → Personal access tokens → Fine-grained tokens → Generate new token**. Dê um nome, escolha uma validade (por exemplo, 90 dias), em *Repository access* selecione **Only select repositories** → `treino-git` e, em *Repository permissions*, marque **Contents: Read and write**. Copie o token assim que ele aparecer, porque o GitHub não mostra de novo. No `git push`, quando o Git pedir *Username*, digite seu usuário e, em *Password*, cole o **token** (não a senha da conta).

> **⚠️ Trate o token como uma senha.** Não o coloque em arquivo do projeto, não cole em chat e não o escreva dentro da URL do remote (`https://usuario:TOKEN@github.com/...`): ele ficaria gravado em texto no `.git/config` e apareceria no `git remote -v`.

**Qual escolher?** No Windows, comece pela A. No Linux e no macOS, pela B. Use a C se prefere configurar uma vez e esquecer, e a D só como último recurso.

**Quando o envio dá certo**, o fim da saída do `git push` é parecido com este (os números mudam):

```text
Enumerating objects: 4, done.
Counting objects: 100% (4/4), done.
Compressing objects: 100% (3/3), done.
Writing objects: 100% (4/4), 588 bytes | 196.00 KiB/s, done.
Total 4 (delta 0), reused 0 (delta 0), pack-reused 0
To https://github.com/SEU-USUARIO/treino-git.git
 * [new branch]      main -> main
branch 'main' set up to track 'origin/main'.
```

A linha `* [new branch]  main -> main` diz que a `main` foi criada no GitHub, e a última confirma que o `-u` ligou as duas.

> **✅ Seu projeto está no GitHub!** A flag `-u` no `git push -u origin main` configura o rastreamento automático. Nos próximos pushes, basta digitar `git push` — sem precisar especificar o remote e o branch toda vez.

> **💡 Por que `git branch -M main` se eu já configurei a Parte 0?** Com a configuração da Parte 0, seus repositórios novos já nascem em `main` e esse comando não muda nada. Ele é um seguro para repositórios criados antes da configuração ou em outro computador, onde a branch inicial pode ter saído como `master`. Para ver o nome atual, use `git branch --show-current`.

### 03 — Clonando em outro computador

Para baixar o projeto em outro computador ou pasta:

```bash
git clone https://github.com/SEU-USUARIO/treino-git.git
```

### 04 — E se o projeto que eu clonei usa `master`?

Projetos mais antigos ainda usam `master` como branch principal. **Você não precisa mudar nenhuma configuração:** o `git clone` traz a branch que o servidor definiu como padrão, e o seu `init.defaultBranch` é ignorado. Basta trabalhar com o nome que o projeto usa.

```bash
git clone https://github.com/alguem/projeto-antigo.git
cd projeto-antigo

git branch --show-current                      # a branch que veio no clone (ex.: master)
git remote show origin | grep "HEAD branch"    # a branch padrão no servidor
```

| Situação | O que fazer |
|---|---|
| Criar sua branch de trabalho | `git switch -c feature/minha-melhoria` (ela sai da branch em que você está) |
| Primeiro envio dessa branch | `git push -u origin feature/minha-melhoria`; depois disso, só `git push` |
| Atualizar a branch principal | `git switch master` → `git pull` |
| Vontade de renomear `master` para `main` | **Não renomeie projeto de terceiros:** a decisão é do dono. Renomeando só no seu computador, o `git push origin main` cria uma branch nova no servidor em vez de atualizar a `master` |

> **💡 Dica:** usar `git push` e `git pull` sem escrever o nome da branch evita erro de digitação entre projetos que usam `main` e `master`. Funciona porque o clone (ou o `-u` do primeiro push) já liga a sua branch à branch remota.

### 05 — Trazendo mudanças do GitHub: fetch e pull

Às vezes o GitHub tem commits que o seu computador ainda não tem: alguém editou o projeto pelo navegador, ou você trabalhou em outro computador. Para trazê-los, existem dois comandos:

| Comando | O que faz | Mexe nos seus arquivos? |
|---|---|---|
| `git fetch` | **Só baixa** as novidades e atualiza o que o Git sabe sobre o GitHub (a referência `origin/main`) | **Não** |
| `git pull` | Faz o `fetch` e, em seguida, **junta** (merge) o que baixou na sua branch atual | **Sim** |

Em resumo: **`git pull` = `git fetch` + `git merge`**.

#### Por que olhar antes de juntar?

Porque o `fetch` deixa você **investigar sem arriscar nada**. Imagine que alguém editou o `README.md` pelo navegador do GitHub. No seu computador, rode:

```bash
git fetch
```

```text
remote: Enumerating objects: 5, done.
remote: Counting objects: 100% (5/5), done.
remote: Compressing objects: 100% (2/2), done.
remote: Total 3 (delta 0), reused 0 (delta 0), pack-reused 0
Unpacking objects: 100% (3/3), 298 bytes | 298.00 KiB/s, done.
From https://github.com/SEU-USUARIO/treino-git
   bc534f3..e61baae  main       -> origin/main
```

A última linha diz que a `origin/main` andou. Os seus arquivos continuam **intactos**: o `README.md` ainda não tem a linha nova. Agora você pode investigar:

```bash
git status -sb
git log --oneline main..origin/main
git diff main origin/main
```

O `git status -sb` mostra `## main...origin/main [behind 1]` (o GitHub tem 1 commit a mais que você). O `git log` lista quais são esses commits, e o `git diff` mostra o que mudou, linha por linha:

```text
e61baae Update README.md
```

```text
diff --git a/README.md b/README.md
index 6e5d1ac..6ab5c2d 100644
--- a/README.md
+++ b/README.md
@@ -1 +1,2 @@
 # Meu Cartão de Visita
+Editado pelo navegador.
```

Gostou do que viu? Junte com:

```bash
git merge origin/main
```

O resultado é exatamente o de um `git pull`: o Git avança a sua `main` (**fast-forward**) e o `README.md` ganha a linha nova.

> **💡 Qual usar no dia a dia?** O `git pull` resolve a maioria dos casos. Use o `git fetch` quando quiser **olhar antes** de mexer nos seus arquivos: por exemplo, quando você tem trabalho pela metade e quer saber o que mudou no GitHub.

---

## Capítulo 4 — Commits Profissionais e .gitignore

### 01 — Mensagens de commit: boas vs. ruins

A mensagem do commit é o que vai aparecer no histórico do projeto. Uma mensagem boa vale ouro — tanto para você no futuro quanto para a sua equipe.

| ❌ Mensagem ruim | ✅ Mensagem boa (Conventional Commits) |
|---|---|
| `commit` | `feat: adiciona página inicial` |
| `atualizei` | `fix: corrige bug de login` |
| `corrigi` | `docs: atualiza README` |
| `final agora vai` | `chore: atualiza dependências` |

> **📐 Conventional Commits:** o padrão usa prefixos como `feat:` (nova funcionalidade), `fix:` (correção), `docs:` (documentação) e `chore:` (tarefas de manutenção). É o padrão adotado nas melhores equipes do mercado.

### 02 — Criando o .gitignore

Crie um arquivo chamado `.gitignore` na raiz do projeto. Ele diz ao Git quais arquivos deve ignorar — senhas, dependências e arquivos temporários **nunca** devem ir para o repositório.

```gitignore
# Dependências
node_modules/
venv/
__pycache__/

# Builds
dist/
build/

# Variáveis de ambiente (nunca commitar!)
.env
.env.local

# Logs e temporários
*.log
.DS_Store
```

Depois salve e faça o commit:

```bash
git add .gitignore
git commit -m "chore: adiciona .gitignore"
```

### 03 — Evoluindo o cartão de visita

Agora vamos dar forma ao site. Cada mudança lógica vira **um commit separado**: isso se chama **commit atômico**, e facilita revisar, desfazer e entender o histórico depois.

> **🧪 Experimente agora**
>
> **1) O estilo.** No VS Code, crie o arquivo `style.css` com este conteúdo:
>
> ```css
> body { font-family: system-ui, sans-serif; max-width: 40rem; margin: 2rem auto; padding: 0 1rem; line-height: 1.5; }
> header { border-bottom: 2px solid #ddd; margin-bottom: 1.5rem; }
> nav a { margin-right: 1rem; }
> footer { margin-top: 2rem; color: #666; font-size: 0.9rem; }
> ```
>
> No `index.html`, dentro do `<head>`, logo abaixo da linha `<title>`, acrescente:
>
> ```html
> <link rel="stylesheet" href="style.css">
> ```
>
> Salve os dois arquivos e faça o commit:
>
> ```bash
> git add style.css index.html
> git commit -m "feat: adiciona estilo ao cartão de visita"
> ```
>
> **2) O seu conteúdo.** No `index.html`, troque `Seu Nome` pelo seu nome e `Estudando Git e GitHub` por uma frase sua. Depois:
>
> ```bash
> git add index.html
> git commit -m "feat: personaliza nome e apresentação"
> ```
>
> **3) Envie para o GitHub e confira o histórico:**
>
> ```bash
> git push
> git log --oneline
> ```
>
> **Resultado esperado:** o `git log --oneline` mostra os 4 commits (o inicial, o `.gitignore`, o estilo e o seu conteúdo), e o site no GitHub já mostra os arquivos novos. Dê um clique duplo no `index.html`, na pasta do projeto, para ver o cartão de visita no navegador.

> **💡 Por que só `git push`?** O `-u` do Capítulo 3 ligou a sua branch local à branch `main` do GitHub, então não precisa escrever `origin main` de novo.

---

## 🧪 Prática da Parte 1

Hora de consolidar. Tente resolver os dois exercícios **sem olhar** a solução: o aprendizado está no esforço. Se travar, o passo a passo está no **Apêndice D**.

### Exercício 01 — Cartão de visita 0.1

**Situação:** o seu cartão de visita já existe, mas está genérico e o histórico tem poucos commits.

**Objetivo:** praticar o ciclo editar → `git add` → `git commit` com **commits atômicos** e mensagens no padrão Conventional Commits.

**Sua missão:**

1. No `index.html`, dentro de `<main>`, acrescente uma seção **Habilidades**: um título `<h2>` e uma lista `<ul>` com três itens.
2. No `style.css`, acrescente uma regra para deixar a lista mais bonita.
3. No `README.md`, descreva o projeto em uma frase.
4. Faça **três commits separados**, um para cada mudança, com os prefixos `feat:`, `feat:` e `docs:`.

**✅ Como saber que deu certo:**

- `git status -s` não mostra nada (nenhuma mudança pendente).
- `git log --oneline` mostra três commits novos, cada um com a sua mensagem.
- `git show --stat` no último commit lista **só** o `README.md`.

### Exercício 05 — Sincronizando com o GitHub

**Situação:** o seu cartão de visita está no GitHub e no seu computador. E se o GitHub for alterado por outro caminho, como o navegador?

**Objetivo:** entender a **ida e volta** entre o computador e o GitHub: o `git push` leva as suas mudanças, e o `git pull` traz as de lá.

**Sua missão:**

1. Confira com `git remote -v` e `git status -sb` que o projeto está conectado e em dia com o GitHub.
2. Acrescente o seu nome ao `README.md`, faça o commit e envie com `git push`, sem escrever `origin main`.
3. No GitHub, abra o `README.md`, clique no ícone de lápis, escreva uma linha nova e confirme com **Commit changes**.
4. De volta ao terminal, rode `git fetch` e depois `git status -sb`. Então traga a mudança com `git pull`.

**✅ Como saber que deu certo:**

- Depois do `git fetch`, a primeira linha de `git status -sb` ganha uma marca no fim, como `[behind 1]` (o GitHub tem 1 commit que você ainda não tem; no Git em português, o rótulo pode aparecer traduzido).
- Depois do `git pull`, a linha volta a ser só `## main...origin/main`, e o `README.md` mostra o texto escrito no navegador.
- `git log --oneline` mostra os dois commits: o seu e o do GitHub.

### ✅ Checkpoint: faça sem consultar

Num terminal novo, sem abrir o livro, tente cada item. Se travar, volte ao trecho indicado.

| # | Desafio | Se travar, revise |
|---|---|---|
| 1 | Em uma pasta vazia, criar um repositório, um arquivo e o primeiro commit com mensagem no padrão Conventional Commits | Capítulo 2, seção 03 |
| 2 | Mostrar o histórico com uma linha por commit | Capítulo 2, seção 03 |
| 3 | Explicar a diferença entre Working Directory, Staging Area e repositório local | Capítulo 2, seção 04 |
| 4 | Criar um `.gitignore` que ignore `*.log` e `.env` e provar que o `git status` não lista um arquivo `teste.log` | Capítulo 4, seção 02 |
| 5 | Dar um exemplo de mensagem de commit boa e um de ruim | Capítulo 4, seção 01 |

---

## ✅ Fim da Parte 1

Você agora já sabe:

- O que é Git e GitHub — e a diferença entre eles
- Criar um repositório local com `git init`
- Fazer commits e navegar pelo histórico
- Enviar o projeto para o GitHub com `git push`
- Autenticar no GitHub (navegador, GitHub CLI, SSH ou token)
- Escrever mensagens de commit profissionais
- Ignorar arquivos desnecessários com `.gitignore`
- Montar o seu cartão de visita com commits atômicos
- Sincronizar mudanças com o GitHub usando `push` e `pull`

---

## Próximo passo

Vá para a **Parte 2 — Colaboração**, onde você vai aprender a trabalhar com branches — o recurso que faz o Git brilhar de verdade. O seu cartão de visita vai ganhar as seções **Sobre** e **Contato**, cada uma desenvolvida na sua própria branch.
