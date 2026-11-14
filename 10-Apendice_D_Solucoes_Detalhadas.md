---
title: "Apêndice D — Soluções Detalhadas dos Exercícios Práticos"
section: "Apêndices"
series: "Git & GitHub — Do zero ao nível profissional"
author: Esron
brand: Esron Tech Books
exercises:
  - "Ex. 01 — Cartão de Visita 0.1"
  - "Ex. 02 — Branches no Cartão de Visita"
  - "Ex. 03 — Desfazendo um Erro no Meio do Histórico"
  - "Ex. 04 — Simulando Main vs Master"
  - "Ex. 05 — Sincronizando com o GitHub"
  - "Ex. 06 — Corrigindo Remote Errado"
  - "Ex. 07 — PC Formatado: Recuperando o Projeto"
  - "Ex. 08 — Dois PCs, Um Projeto"
  - "Ex. 09 — Equipe com Arquivos Diferentes"
  - "Ex. 10 — Conflito de Verdade"
  - "Ex. 11 — Fork + Pull Request de Verdade"
  - "Ex. 12 — Sua Primeira Contribuição Real"
---

# Apêndice D — Soluções Detalhadas dos Exercícios Práticos

Esta seção traz as soluções completas dos 12 exercícios práticos. Os enunciados ficam no fim de cada Parte: Exercícios 01 e 05 na Parte 1; 02, 09, 10 e 11 na Parte 2; 03, 04, 06, 07 e 08 na Parte 3; e o 12, na Parte 4. O Capítulo 15 traz o índice.

> **💡 Recomendação:** tente resolver cada exercício sozinho antes de consultar a solução. O aprendizado acontece no esforço — a solução aqui é para confirmar, corrigir ou desbloquear, não para substituir a tentativa.

---

## Exercício 01 — Cartão de Visita 0.1

**Situação:** o seu cartão de visita já existe (Parte 1), mas está genérico e o histórico tem poucos commits.

**Objetivo:** praticar o ciclo editar → `git add` → `git commit` com **commits atômicos** e mensagens no padrão Conventional Commits.

### Solução passo a passo

```bash
cd treino-git

# 1. No VS Code, abra o index.html e, dentro de <main>, depois do primeiro parágrafo, acrescente:
#      <h2>Habilidades</h2>
#      <ul>
#        <li>Git</li>
#        <li>HTML</li>
#        <li>CSS</li>
#      </ul>
#    Salve e commite SÓ esse arquivo:
git add index.html
git commit -m "feat: adiciona seção de habilidades"

# 2. No style.css, acrescente ao final:  main ul { padding-left: 1.2rem; }
git add style.css
git commit -m "feat: estiliza a lista de habilidades"

# 3. No README.md, escreva uma frase sobre o projeto
git add README.md
git commit -m "docs: descreve o projeto no README"

# 4. Conferir
git status -s
git log --oneline
git show --stat
```

**✅ Resultado esperado:**
- `git status -s` não mostra nada
- `git log --oneline` exibe três commits novos, na ordem em que você os fez
- `git show --stat` mostra **só** o `README.md` no último commit

> *Um commit atômico guarda uma única mudança lógica. Por isso o passo a passo usa `git add arquivo`, e não `git add .`: assim cada commit leva só o que você quer. Mais adiante, essa disciplina é o que permite desfazer (`revert`), copiar (`cherry-pick`) e reorganizar (`rebase`) um commit sem arrastar o resto junto.*

---

## Exercício 02 — Branches no Cartão de Visita

**Situação:** você quer adicionar uma seção nova ao site sem mexer na `main` até ter certeza de que ela está pronta.

**Objetivo:** repetir sozinho o ciclo branch → commit → merge → limpeza.

### Solução passo a passo

```bash
cd treino-git
git switch main
git pull                              # começa em dia com o GitHub

# 1. Criar e mudar para a branch da feature
git switch -c feature/projetos

# 2. No VS Code, no index.html, dentro de <main>, logo abaixo da seção Sobre, acrescente:
#      <section id="projetos">
#        <h2>Projetos</h2>
#        <ul>
#          <li>Este cartão de visita</li>
#          <li>Meu segundo projeto</li>
#        </ul>
#      </section>
git add index.html
git commit -m "feat: adiciona seção de projetos"

# 3. Voltar para a main e integrar
git switch main
git merge feature/projetos            # fast-forward: o editor não abre

# 4. Deletar a branch e enviar ao GitHub
git branch -d feature/projetos
git push

# 5. Verificar o resultado
git branch
git log --oneline --graph
```

**✅ Resultado esperado:**
- `git branch` lista só a `main`
- `git log --oneline --graph` mostra o commit da seção na `main`
- O merge foi fast-forward (nenhum editor abriu) e a seção aparece no navegador

> *Branches permitem trabalhar em paralelo com segurança. Nunca deixe código inacabado na `main`: crie uma branch para cada funcionalidade e só junte quando estiver pronta.*

---

## Exercício 03 — Desfazendo um Erro no Meio do Histórico

**Situação:** você fez três commits no cartão de visita e **já os enviou** ao GitHub. O do meio estava errado.

**Objetivo:** desfazer só o commit errado, sem perder os outros e sem reescrever o histórico.

### Solução passo a passo

```bash
cd treino-git
git switch main
git pull
git switch -c lab-erro

# 1a. No index.html, logo abaixo da seção Sobre, acrescente a seção Idiomas:
#      <section id="idiomas">
#        <h2>Idiomas</h2>
#        <p>Português e inglês básico.</p>
#      </section>
git add index.html
git commit -m "feat: adiciona seção de idiomas"

# 1b. O commit errado: troque o seu nome dentro do <h1> por TESTE TESTE
git add index.html
git commit -m "feat: ajusta o nome"

# 1c. Acrescente a seção Hobbies, abaixo da seção Idiomas:
#      <section id="hobbies">
#        <h2>Hobbies</h2>
#        <p>Escreva aqui o que você gosta de fazer.</p>
#      </section>
git add index.html
git commit -m "feat: adiciona seção de hobbies"

# 2. Enviar a branch para o GitHub
git push -u origin lab-erro

# 3. Desfazer SÓ o commit do meio
git log --oneline                   # copie o código do commit "feat: ajusta o nome"
git revert <código-do-commit>       # o editor abre com Revert "...": salve e feche
git push
git log --oneline
```

**✅ Resultado esperado:**
- `git log --oneline` mostra quatro commits novos, o último deles `Revert "feat: ajusta o nome"`
- O `<h1>` voltou ao seu nome, e as seções Idiomas e Hobbies continuam no arquivo
- O `git push` funcionou sem `--force`: nenhum commit foi reescrito

**Por que o `reset --hard` não serve aqui?** Um `git reset --hard <código>~1` descartaria o commit errado **e também o commit (c)**, que veio depois dele, porque o `reset` volta a branch inteira para um ponto do passado. Além disso, como os commits já estão no GitHub, o `push` seria rejeitado, e só um force push resolveria, o que atrapalha quem já baixou o projeto. O `revert` cria um commit novo que desfaz **apenas** a mudança do commit escolhido, e o resto fica como está.

**Limpeza:** `git switch main`, `git branch -D lab-erro` e `git push origin --delete lab-erro`.

> *Em histórico já compartilhado, desfaça com `revert`. Reescrever o passado (`reset`, `rebase`, `amend`) é para commits que só existem no seu computador.*

---

## Exercício 04 — Simulando Main vs Master

**Situação:** dois históricos completamente separados — problema comum ao conectar repositório local ao GitHub.

**Objetivo:** aprender a mesclar históricos não relacionados com `--allow-unrelated-histories`.

### Solução passo a passo

> **Por que `git init -b master`?** Na Parte 0 você configurou `init.defaultBranch main`, então um `git init` simples já cria a branch `main` e o passo `git checkout --orphan main` falharia (`a branch named 'main' already exists`). Aqui forçamos o nome antigo, `master`, para simular um histórico local anterior ao GitHub. A opção `-b` exige Git 2.28 ou mais novo.

```bash
mkdir teste-unrelated && cd teste-unrelated
git init -b master

# Commit no master (histórico local)
echo "Projeto local" > local.txt
git add . && git commit -m "commit inicial local (master)"

# Criar main como branch órfã (sem histórico compartilhado)
git checkout --orphan main
git rm -rf .
echo "Projeto do GitHub" > github.txt
git add . && git commit -m "commit inicial do GitHub (main)"

# Tentar merge normal — vai falhar
git switch master
git merge main

# Solução: forçar o merge com a flag correta
# (o editor de texto vai abrir: veja logo abaixo como salvar e fechar)
git merge main --allow-unrelated-histories
git log --oneline --graph
```

#### O editor de texto vai abrir: como salvar e fechar

O segundo `git merge` cria um **commit de merge**, e o Git pede a mensagem dele **no editor de texto**. No terminal aparece `hint: Waiting for your editor to close the file...` e o VS Code (o editor que você configurou na Parte 0, com `core.editor "code --wait"`) abre um arquivo assim:

```text
Merge branch 'main'
# Please enter a commit message to explain why this merge is necessary,
# especially if it merges an updated upstream into a topic branch.
#
# Lines starting with '#' will be ignored, and an empty message aborts
# the commit.
```

A primeira linha é a mensagem sugerida. As linhas que começam com `#` são só instruções, e o Git as ignora. Para continuar:

1. **(Opcional)** Troque a primeira linha por uma mensagem sua, por exemplo `merge: une o histórico local ao do GitHub`.
2. **Salve** o arquivo: `Ctrl+S` (no macOS, `Cmd+S`).
3. **Feche a aba** do arquivo: `Ctrl+W` (no macOS, `Cmd+W`). Por causa do `--wait`, o Git só continua depois que você fecha a aba.
4. Volte ao terminal: o merge termina e o prompt reaparece.

> **💡 Se você só fechar a aba, sem mudar nada,** o merge conclui com a mensagem sugerida. Isso é normal e seguro.

> **📖 Usa outro editor (Vim ou nano) ou apagou a mensagem sem querer?** A tabela de atalhos e o que fazer nesse caso estão no Capítulo 6, seção 01.

#### 🚀 Recurso avançado: `--no-edit`

Só use este atalho depois de dominar o fluxo acima.

```bash
git merge main --allow-unrelated-histories --no-edit
```

O `--no-edit` **aceita a mensagem sugerida** (`Merge branch 'main'`) sem abrir o editor. É um ganho de produtividade, mas o manual do Git o descreve como uso "geralmente desaconselhado", porque o editor existe justamente para você **explicar e justificar** o merge. Por isso, o uso principal é:

- **Scripts e automações** (uma rotina que sincroniza repositórios, um passo de CI), em que ninguém está diante do terminal para fechar o editor. Sem terminal, o Git já dispensa o editor sozinho; o `--no-edit` deixa a intenção explícita e garante o mesmo comportamento se o script rodar num terminal.
- **Fluxos em que o histórico detalhado das mensagens de merge não é uma exigência da equipe**, como num repositório pessoal ou de testes, que é o caso deste exercício.

**Evite** o `--no-edit` em equipes que usam a mensagem do merge para registrar *por que* a união foi feita (decisões, conflitos resolvidos, número do ticket). Nesses projetos, mantenha o editor e escreva a mensagem.

**✅ Resultado esperado:**
- O primeiro `git merge` retorna `refusing to merge unrelated histories`
- Com `--allow-unrelated-histories`, o editor abre para a mensagem do merge. Ao salvar e fechar a aba (ou usando `--no-edit`), o merge é concluído e ambos os arquivos existem
- `git log --oneline --graph` mostra as duas linhas se unindo, com o commit `Merge branch 'main'` no topo

> *Quando o GitHub criar o repositório com README e você já tiver commits locais, use `--allow-unrelated-histories`. Evite isso criando o repositório sem "Initialize with README".*

---

## Exercício 05 — Sincronizando com o GitHub

**Situação:** o seu cartão de visita está no GitHub e no seu computador. E se o GitHub for alterado por outro caminho, como o navegador?

**Objetivo:** entender a **ida e volta** entre o computador e o GitHub: o `git push` leva as suas mudanças, e o `git pull` traz as de lá.

### Solução passo a passo

```bash
cd treino-git

# 1. Conferir a conexão e se está tudo em dia
git remote -v                    # mostra a URL do seu repositório no GitHub
git status -sb                   # a primeira linha deve ser: ## main...origin/main

# 2. No VS Code, acrescente seu nome ao README.md e salve. Depois:
git add README.md
git commit -m "docs: adiciona autor ao README"
git push                         # sem "origin main": o -u do Capítulo 3 já ligou as branches

# 3. No GitHub (navegador): abra o README.md, clique no ícone de lápis (Edit),
#    escreva uma linha nova e confirme com "Commit changes".

# 4. De volta ao terminal:
git fetch                        # baixa a informação, sem mexer nos seus arquivos
git status -sb                   # agora aparece uma marca no fim, como [behind 1]
git pull                         # traz a mudança para os seus arquivos
git status -sb                   # de volta a: ## main...origin/main
git log --oneline                # os dois commits: o seu e o do GitHub
```

**✅ Resultado esperado:**
- Depois do `git fetch`, `git status -sb` termina com `[behind 1]` (no Git em português, o rótulo pode aparecer traduzido)
- Depois do `git pull`, o `README.md` mostra a linha escrita no navegador, e a primeira linha volta a ser só `## main...origin/main`
- `git log --oneline` mostra os dois commits

> *O Git e o GitHub são coisas separadas: o GitHub só muda no seu computador quando você pede, com `git pull`. O `git fetch` só atualiza o que o Git sabe sobre o GitHub (por isso o `[behind 1]` aparece antes do `pull`). Se o `git push` pedir login, veja a seção de autenticação do Capítulo 3.*

---

## Exercício 06 — Corrigindo Remote Errado

**Situação:** o seu repositório local aponta para uma URL errada no GitHub.

**Objetivo:** identificar e corrigir um remote configurado incorretamente.

### Solução passo a passo

```bash
# 1. No GitHub: crie um repositório VAZIO chamado lab-remote (sem README)

# 2. Numa pasta de teste, crie um repositório com um commit
mkdir lab-remote && cd lab-remote
git init
# no VS Code, crie um arquivo teste.txt com uma linha de texto
git add teste.txt
git commit -m "feat: primeiro commit do laboratório"

# 3. Conecte com a URL ERRADA (repare no lab-remtoe) e tente enviar
git remote add origin https://github.com/SEU-USUARIO/lab-remtoe.git
git remote -v
git push -u origin main               # FALHA: repositório não encontrado

# 4. Corrija o remote e envie de novo
git remote set-url origin https://github.com/SEU-USUARIO/lab-remote.git
git remote -v
git push -u origin main
git status -sb
```

**✅ Resultado esperado:**
- O primeiro `push` falha com `Repository not found`. Em alguns casos, o Git pede login em vez disso: o GitHub responde assim para repositórios que não existem
- Depois do `set-url`, o `git remote -v` mostra a URL correta
- O segundo `push` funciona, e `git status -sb` mostra `## main...origin/main`

> *Sempre confira o `git remote -v` antes do primeiro push de um repositório novo. Um erro de digitação na URL é fácil de corrigir com `git remote set-url`.*

---

## Exercício 07 — PC Formatado: Recuperando o Projeto

**Situação:** o seu computador foi formatado e você precisa retomar o trabalho de onde parou.

**Objetivo:** recuperar um projeto a partir do GitHub e entender **o que volta e o que não volta**.

### Solução passo a passo

```bash
# 1. Na treino-git, faça um commit de teste que NÃO será enviado (de propósito)
cd treino-git
# no index.html, faça uma mudança pequena no rodapé
git add index.html
git commit -m "feat: teste que não será enviado"

# 2. Simule o computador novo: clone para uma pasta nova, fora da treino-git
cd ..
git clone https://github.com/SEU-USUARIO/treino-git.git treino-git-novo-pc
cd treino-git-novo-pc

# 3. Compare o clone com a pasta original
git log --oneline
git status -s
git config user.name                 # num computador realmente novo, isso apareceria vazio
```

**✅ Resultado esperado:**
- `git log --oneline` no clone mostra todo o histórico que foi enviado ao GitHub
- `git status -s` no clone não mostra nada
- O commit de teste **não** aparece no clone: ele só existia no computador "antigo"

**Num computador realmente novo**, você ainda precisaria, antes do `git clone`: instalar o Git e o VS Code (Parte 0), configurar `user.name` e `user.email` com `git config --global` e autenticar no GitHub (seção de autenticação do Capítulo 3).

**Limpeza:** na `treino-git`, descarte o commit de teste com `git reset --hard HEAD~1` (ele nunca foi enviado, então não há nada a preservar) e apague a pasta de simulação com `rm -r ../treino-git-novo-pc`.

> *O GitHub é a sua fonte da verdade, mas só do que foi enviado. Faça `git push` com frequência: o que ficou só no computador some junto com ele.*

---

## Exercício 08 — Dois PCs, Um Projeto

**Situação:** você trabalha no mesmo projeto em casa e no trabalho e precisa mantê-los sincronizados. A `treino-git` será a **Casa**, e a `treino-git-b`, o **Trabalho**.

**Objetivo:** praticar o fluxo **pull → trabalhar → push** entre dois ambientes, com uma branch compartilhada.

### Solução passo a passo

```bash
# 1. CASA: criar a branch, trabalhar e enviar
cd treino-git
git switch main
git pull
git switch -c feature/tarefa-do-dia
# no index.html, acrescente <li>Linux</li> ao fim da lista de Habilidades
git add index.html
git commit -m "feat: adiciona Linux às habilidades"
git push -u origin feature/tarefa-do-dia

# 2. TRABALHO: baixar as novidades e continuar na mesma branch
cd ../treino-git-b
git switch main
git pull
git fetch
git switch feature/tarefa-do-dia      # o Git cria a branch local ligada à do GitHub
# no index.html, acrescente <li>Bash</li> ao fim da lista de Habilidades
git add index.html
git commit -m "feat: adiciona Bash às habilidades"
git push
git branch -vv                        # mostra a ligação com origin/feature/tarefa-do-dia

# 3. CASA: trazer o trabalho do outro computador
cd ../treino-git
git pull
git log --oneline
```

**✅ Resultado esperado:**
- No Trabalho, `git branch -vv` mostra `[origin/feature/tarefa-do-dia]` ao lado da branch
- Na Casa, o `git pull` apenas avança (fast-forward), sem conflito
- Nas duas pastas, a lista de Habilidades tem `Linux` e `Bash`

**Limpeza:** apague a branch no GitHub e nas duas pastas: `git switch main`, `git branch -D feature/tarefa-do-dia` e `git push origin --delete feature/tarefa-do-dia`.

> *Pull antes, push depois. Esse hábito evita a maior parte dos conflitos em projetos pessoais e garante que você nunca perca trabalho ao trocar de máquina.*

---

## Exercício 09 — Equipe com Arquivos Diferentes

**Situação:** duas pessoas do time trabalham no mesmo projeto ao mesmo tempo, mas em arquivos diferentes. Você vai interpretar as duas.

**Objetivo:** ver o Git juntar o trabalho sozinho, sem conflito.

### Solução passo a passo

```bash
# Preparação: a Pessoa B é um segundo clone, ao lado do treino-git
cd ..
git clone https://github.com/SEU-USUARIO/treino-git.git treino-git-b

# 1. Pessoa A (treino-git)
cd treino-git
git switch -c feature/cores
# No style.css, troque a cor do rodapé: color: #666  ->  color: #444
git add style.css
git commit -m "feat: escurece a cor do rodapé"
git switch main
git merge feature/cores               # fast-forward
git push

# 2. Pessoa B (treino-git-b), que ainda não sabe do commit da A
cd ../treino-git-b
git switch -c feature/readme-b
# No README.md, acrescente uma frase em uma linha nova
git add README.md
git commit -m "docs: acrescenta contexto ao README"

# 3. Pessoa B volta para a main, atualiza e junta
git switch main
git pull                              # fast-forward: traz o commit da A
git merge feature/readme-b            # commit de merge AUTOMÁTICO (o editor abre: salve e feche)
git push

# 4. Pessoa A recebe o trabalho da B
cd ../treino-git
git pull
git log --oneline --graph
```

**✅ Resultado esperado:**
- No passo 3, o `git pull` apenas avança (fast-forward). Quem cria o **commit de merge automático** é o `git merge`, porque a `main` andou depois que a Pessoa B criou a branch
- Nenhum conflito: cada pessoa mexeu em um arquivo diferente
- Nas duas pastas, o `style.css` tem a mudança da A e o `README.md` tem a da B
- `git log --oneline --graph` mostra as duas linhas se unindo no commit `Merge branch 'feature/readme-b'`

> *Quando as pessoas editam arquivos (ou trechos) diferentes, o Git resolve o merge sozinho. Dividir bem as responsabilidades é a melhor forma de evitar conflitos.*

---

## Exercício 10 — Conflito de Verdade

**Situação:** as duas pessoas editaram a **mesma linha**, e a Pessoa B esqueceu de dar `git pull` antes de trabalhar. É o conflito mais comum do dia a dia.

**Objetivo:** viver o ciclo inteiro: push rejeitado, `git pull` com conflito e resolução.

### Solução passo a passo

```bash
# Preparação: as pastas treino-git (Pessoa A) e treino-git-b (Pessoa B), em dia com o GitHub

# 1. Pessoa A: troque o texto do parágrafo do rodapé no index.html
#      <p>Feito com Git e GitHub, versão da Pessoa A</p>
cd treino-git
git add index.html
git commit -m "feat: rodapé da Pessoa A"     # direto na main, de propósito
git push

# 2. Pessoa B (sem dar pull): troque a MESMA linha
#      <p>Feito com Git e GitHub, versão da Pessoa B</p>
cd ../treino-git-b
git add index.html
git commit -m "feat: rodapé da Pessoa B"
git push                                      # REJEITADO: o GitHub tem um commit que a B não tem

# 3. Pessoa B: baixar e juntar
git pull                                      # CONFLITO no index.html
```

O `index.html` da Pessoa B fica assim, com o marcador de baixo mostrando o código do commit da Pessoa A (os códigos serão diferentes no seu repositório):

```text
<<<<<<< HEAD
    <p>Feito com Git e GitHub, versão da Pessoa B</p>
=======
    <p>Feito com Git e GitHub, versão da Pessoa A</p>
>>>>>>> ada117ff22713f11536a3528ed3fce0476fac216
```

### Resolvendo o conflito

```bash
# 4. No VS Code, troque o bloco inteiro (marcadores incluídos) por uma linha que una as duas:
#      <p>Feito com Git e GitHub, por duas pessoas</p>
git add index.html                            # marca o conflito como resolvido
git commit                                    # o editor abre com "Merge branch 'main' of ...": salve e feche
git push                                      # agora passa

# 5. Pessoa A recebe a resolução
cd ../treino-git
git pull
git log --oneline --graph
```

**✅ Resultado esperado:**
- O `git push` da Pessoa B é rejeitado com `! [rejected] main -> main (fetch first)`
- O `git pull` mostra `CONFLICT (content): Merge conflict in index.html` (no Git em português, a mensagem aparece traduzida)
- Os marcadores `<<<<<<<`, `=======` e `>>>>>>>` somem depois da edição
- `git log --oneline --graph` mostra as duas linhas (A e B) se unindo no commit de merge
- A Pessoa A fica com a linha combinada depois do `git pull`

> *Conflito não é falha do Git: é o Git pedindo que você decida. A regra de ouro para evitar o push rejeitado é simples: dê `git pull` antes de começar a trabalhar e antes de dar `git push`.*

---

## Exercício 11 — Fork + Pull Request de Verdade

**Situação:** você quer fazer a sua primeira contribuição para um projeto open source real.

**Objetivo:** executar o fluxo completo (fork, clone, branch, commit, Pull Request) num projeto criado justamente para praticar: o **first-contributions**.

### Solução passo a passo

```bash
# 1. No GitHub: abra github.com/firstcontributions/first-contributions e clique em Fork

# 2. Clone o SEU fork (não o original)
git clone https://github.com/SEU-USUARIO/first-contributions.git
cd first-contributions

# 3. Conecte o projeto original como upstream e confira
git remote add upstream https://github.com/firstcontributions/first-contributions.git
git remote -v

# 4. Crie a branch com um nome descritivo
git switch -c add-seu-nome

# 5. No VS Code, abra o Contributors.md (Ctrl+G leva a uma linha, por exemplo a 500)
#    e acrescente, NO MEIO do arquivo (nem no começo, nem no fim), uma linha como esta:
#      - [Seu Nome](https://github.com/SEU-USUARIO)
git add Contributors.md
git commit -m "Add Seu Nome to Contributors list"

# 6. Envie para o SEU fork (não para o upstream)
git push -u origin add-seu-nome

# 7. No GitHub: botão "Compare & pull request" -> "Create pull request"
```

**✅ Resultado esperado:**
- `git remote -v` mostra dois remotos: `origin` (o seu fork) e `upstream` (o original)
- O Pull Request aparece em `firstcontributions/first-contributions`, esperando revisão
- Depois do merge feito pelo responsável, o seu nome entra no projeto e o GitHub avisa você

> **`origin` vs `upstream`**
>
> - `origin` → seu fork (você tem permissão de escrita)
> - `upstream` → repositório original (somente leitura para você)
>
> Nunca tente dar push direto no `upstream`.

> *O fluxo Fork + PR é como milhões de projetos open source recebem contribuições todos os dias. Repare que o first-contributions tem o próprio padrão de mensagem de commit (`Add ... to Contributors list`): em projeto alheio, siga sempre o padrão do projeto.*

---

## Exercício 12 — Sua Primeira Contribuição Real

**Situação:** você quer deixar uma contribuição sua num projeto open source que existe de verdade.

**Objetivo:** percorrer o ciclo completo de uma contribuição: escolher uma issue, combinar com o projeto, implementar, abrir o Pull Request e responder à revisão.

### Roteiro passo a passo

Este exercício não tem uma única resposta, porque cada pessoa contribui com um projeto diferente. Siga o roteiro:

**1. Encontrar a issue.** Na barra de busca do GitHub, escolha **Issues** e pesquise:

```text
is:issue is:open label:"good first issue" no:assignee
```

Para afunilar, acrescente a sua linguagem (por exemplo, `language:Python`). Todo repositório tem uma página `/contribute` (`github.com/DONO/PROJETO/contribute`) que lista as issues com esse rótulo. Correções de documentação, de texto e de exemplos são contribuições legítimas, e ótimas para começar.

Antes de escolher, confirme que o projeto está vivo (commits e PRs mesclados nas últimas semanas), que a issue não tem responsável e que não há PR aberto para ela.

**2. Ler as regras.** Abra o `CONTRIBUTING.md` e o `CODE_OF_CONDUCT.md` do projeto. Veja também o modelo de Pull Request e o padrão dos commits recentes:

```bash
git log --oneline -10
```

**3. Combinar antes de começar.** Comente na issue, em inglês simples, e espere a resposta:

```text
Hi! I'd like to work on this issue. Is it still available?
```

**4. Preparar o ambiente.** Faça o fork pelo botão **Fork** e depois:

```bash
git clone https://github.com/SEU-USUARIO/NOME-DO-PROJETO.git
cd NOME-DO-PROJETO
git remote add upstream https://github.com/DONO-ORIGINAL/NOME-DO-PROJETO.git
git remote -v
git switch -c fix-descricao-curta
```

**5. Fazer a mudança e enviar.** Mantenha a mudança **pequena e focada**, rode os testes do projeto (se houver) e use o padrão de mensagem dele:

```bash
git add arquivo-alterado
git commit -m "<mensagem no padrão do projeto>"
git push -u origin fix-descricao-curta
```

**6. Abrir o Pull Request** pelo botão **Compare & pull request**, apontando para a branch padrão do projeto. Preencha o modelo dele; se não houver um, use este:

```text
Fixes #123

What changed: corrected the typo in the installation guide.
Why: the command in step 2 failed because of the typo.
How I tested: followed the guide from scratch on a clean install.
```

O `Fixes #123` liga o PR à issue e a fecha sozinha quando o PR for mesclado na branch padrão. O número é o da issue, no repositório original.

**7. Responder à revisão.** Faça as mudanças pedidas na mesma branch e dê `git push`: o Pull Request se atualiza sozinho. Se pedirem para juntar commits ou refazer a base, use o que você aprendeu no Capítulo 9.

**8. Atualizar a sua branch, se o projeto andou.** Enquanto o PR está aberto, o projeto original pode receber commits novos. Duas opções:

```bash
git fetch upstream

# Opção A (mais simples, sem force): juntar o projeto na sua branch
git merge upstream/main
git push

# Opção B (histórico linear), se o projeto preferir ou pedir:
git rebase upstream/main
git push --force-with-lease
```

Na opção B, o `git push` comum é recusado (`non-fast-forward`), porque o rebase reescreveu os commits. O `--force-with-lease` é aceitável aqui **porque a branch é sua**, criada só para esse PR. Nunca use force push em branches compartilhadas. A branch padrão do projeto pode se chamar `main` ou `master`: confira com `git remote show upstream`.

**✅ Antes de abrir o Pull Request, confira:**

- Li o `CONTRIBUTING.md` e segui o padrão do projeto.
- Rodei os testes do projeto, se existirem.
- Revisei o `git diff` linha a linha e entendo tudo o que estou enviando.
- A mudança é pequena e resolve **só** o que a issue pede.

**✅ Resultado esperado:**
- O Pull Request aparece no repositório original e está ligado à issue
- Você respondeu a todos os comentários da revisão
- Mesclado ou não, você completou o ciclo e recebeu feedback real

> *Contribuir é diferente de praticar: tem pessoas de verdade do outro lado. Seja cordial, paciente e objetivo. O primeiro Pull Request costuma ser o mais difícil: depois dele, o ciclo vira rotina.*

---

*Fim do Apêndice D*

*Git & GitHub: Do zero ao nível profissional · Esron · 2026*
