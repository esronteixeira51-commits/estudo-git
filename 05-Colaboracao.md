---
title: "Colaboração"
subtitle: "Nível Intermediário"
section: "Parte 2"
series: "Git & GitHub — Do zero ao nível profissional"
author: Esron
brand: Esron Tech Books
chapters:
  - "Capítulo 5 — Branches: O Coração do Git"
  - "Capítulo 6 — Merge, Conflitos e Pull Requests"
  - "Capítulo 7 — Trabalhando em Equipe e Open Source"
---

# Parte 2 — Colaboração

> *Nível Intermediário*

Agora que você já sabe andar sozinho com Git, vamos aprender a **andar com outras pessoas** — ou com você mesmo em momentos diferentes.

Trabalhar sozinho é fácil. Trabalhar em equipe é onde a maioria das pessoas se enrola.

> **A ideia central desta parte:** branches são o segredo. Elas permitem que várias pessoas — ou você em funcionalidades diferentes — trabalhem ao mesmo tempo sem pisar no pé umas das outras.
>
> Imagine uma estrada principal (a branch `main`). Cada nova funcionalidade é uma rua paralela que você constrói sem atrapalhar o tráfego. Quando a rua está pronta e testada, você a conecta de volta à estrada principal de forma segura.

Nesta Parte, o seu **cartão de visita** ganha as seções **Sobre** e **Contato**, cada uma construída na sua própria branch. Quando as duas mexerem na mesma linha, você vai ver um conflito de verdade e resolvê-lo. No fim, você faz o seu primeiro Pull Request e uma contribuição real para um projeto open source.

---

## Capítulo 5 — Branches: O Coração do Git

### 01 — O que é uma branch?

Uma branch (ramo) é uma linha independente de desenvolvimento.

Por padrão, todo repositório tem uma branch principal chamada **main** (antigamente era **master**). Ela representa a versão estável do projeto — aquela que está em produção ou pronta para o cliente.

Quando você quer adicionar uma nova funcionalidade, corrigir um bug ou testar algo, você **não trabalha direto na main**. Você cria uma branch separada.

> **🛣️ Analogia simples:** a `main` é a estrada principal da cidade. Cada branch é uma rua paralela onde você pode construir, testar, errar e consertar — sem fechar a estrada principal.

### 02 — Comandos básicos de branches

```bash
# Ver em qual branch você está
git branch

# Criar uma nova branch e já mudar para ela (comando mais usado)
git switch -c feature/login

# Listar todas as branches (locais e remotas)
git branch -a

# Voltar para a branch main
git switch main

# Deletar uma branch após o trabalho ser integrado
git branch -d feature/login

# -D (maiúsculo): força a deleção sem verificar merge
# Use com cuidado — apaga mesmo sem merge
git branch -D feature/login
```

### 03 — Boas práticas de nomes de branches

| Prefixo | Quando usar | Exemplo |
|---|---|---|
| `feature/` | Nova funcionalidade | `feature/cadastro-usuarios` |
| `bugfix/` | Correção de erro | `bugfix/login-erro-500` |
| `hotfix/` | Correção crítica em produção | `hotfix/pagamento-quebrado` |
| `experiment/` | Testes descartáveis | `experiment/nova-ui` |

Exemplo real de criação com nome correto:

```bash
git switch -c feature/cadastro-usuarios
```

> **💡 Dica de fluxo:** faça commits normalmente na sua branch. Quando terminar, volte para a `main` e integre o trabalho. Nunca deixe código inacabado acumulando na `main`.

### 04 — Branches no cartão de visita

Hora de usar branches de verdade. Você vai criar duas, uma para cada seção nova do site, as duas **a partir do mesmo ponto da `main`**. É como duas pessoas (ou duas ideias) trabalhando ao mesmo tempo.

#### 🧪 Experimente agora: a seção Sobre

No terminal, dentro da pasta `treino-git`:

```bash
git switch main
git status -s
git switch -c feature/sobre
```

O `git status -s` não deve mostrar nada. Se mostrar, faça o commit das mudanças pendentes antes de continuar.

No `index.html`, faça duas mudanças e salve:

1. Na linha do `<nav>`, acrescente o link da nova seção:

```html
<nav><a href="#inicio">Início</a> <a href="#sobre">Sobre</a></nav>
```

2. Dentro de `<main>`, logo abaixo do parágrafo `Este é o meu primeiro projeto com Git.`, acrescente:

```html
<section id="sobre">
  <h2>Sobre mim</h2>
  <p>Escreva aqui um parágrafo sobre você.</p>
</section>
```

Depois, faça o commit:

```bash
git add index.html
git commit -m "feat: adiciona seção sobre mim"
```

**Veja a branch funcionando.** Volte para a `main` com `git switch main` e abra o `index.html` no navegador: a seção Sobre **não existe**. Rode `git switch feature/sobre` e atualize a página: ela reaparece. O Git troca os arquivos da pasta conforme a branch em que você está.

#### 🧪 Experimente agora: a seção Contato

Volte para a `main` e crie a segunda branch **a partir dela**, e não da `feature/sobre`:

```bash
git switch main
git switch -c feature/contato
```

No `index.html`, faça duas mudanças e salve:

1. Na **mesma linha do `<nav>`**, acrescente o link de Contato (lembre-se: nesta branch, a linha ainda não tem o link de Sobre):

```html
<nav><a href="#inicio">Início</a> <a href="#contato">Contato</a></nav>
```

2. Dentro de `<footer>`, logo acima da linha `<p>Feito com Git e GitHub</p>`, acrescente:

```html
<section id="contato">
  <h2>Contato</h2>
  <p>Meu GitHub: <a href="https://github.com/SEU-USUARIO">github.com/SEU-USUARIO</a></p>
</section>
```

> **⚠️ Cuidado com o que você publica:** o repositório é público. Use no Contato só o que você aceita mostrar a qualquer pessoa, como o link do seu perfil do GitHub. Evite telefone e endereço.

```bash
git add index.html
git commit -m "feat: adiciona seção de contato"
git log --oneline --graph --all
```

**Resultado esperado:** o grafo mostra **duas linhas saindo do mesmo commit** da `main` (os códigos e a última mensagem serão diferentes no seu repositório):

```text
* e38e0b9 (HEAD -> feature/contato) feat: adiciona seção de contato
| * fc352bd (feature/sobre) feat: adiciona seção sobre mim
|/
* 23306a8 (origin/main, main) docs: adiciona autor ao README
```

> **💡 Por que as duas partem da `main`?** Porque assim elas **divergem**: cada uma tem um commit que a outra não conhece. Isso é o que acontece quando duas pessoas trabalham em paralelo, e é o que vai gerar o conflito do próximo capítulo.

---

## Capítulo 6 — Merge, Conflitos e Pull Requests

### 01 — Fazendo merge: juntando branches

```bash
# 1. Vá para a branch principal
git switch main

# 2. Atualize com as últimas mudanças do remoto
git pull origin main

# 3. Traga o trabalho da sua branch
git merge feature/login
```

> **💡 O que o `git pull` faz?** Ele é um `git fetch` (baixar) seguido de um `git merge` (juntar). Se quiser entender a diferença, veja a seção 05 do Capítulo 3.

Existem dois resultados comuns após um merge:

- **Fast-forward** — o Git simplesmente avança o ponteiro. O histórico fica linear e limpo.
- **Merge commit** — cria um commit especial que une as duas linhas de desenvolvimento. Acontece quando as duas branches divergiram.

#### O merge commit abre o editor de texto: como salvar e fechar

No fast-forward nada abre, porque não nasce nenhum commit. Já o **merge commit** precisa de uma mensagem, e o Git a pede no editor de texto. Nas versões mais recentes do Git, o terminal mostra `hint: Waiting for your editor to close the file...` e o VS Code (configurado na Parte 0 com `core.editor "code --wait"`) abre um arquivo com uma mensagem sugerida, como `Merge branch 'feature/login'`. As linhas que começam com `#` são só instruções, e o Git as ignora.

1. **(Opcional)** Troque a primeira linha por uma mensagem sua.
2. **Salve** o arquivo: `Ctrl+S` (no macOS, `Cmd+S`).
3. **Feche a aba** do arquivo: `Ctrl+W` (no macOS, `Cmd+W`). Por causa do `--wait`, o Git só continua depois que você fecha a aba.

Fechar a aba sem mudar nada é seguro: o merge conclui com a mensagem sugerida.

| Editor | Para salvar e sair |
|---|---|
| VS Code (Parte 0) | `Ctrl+S` e depois fechar a aba com `Ctrl+W` |
| Vim (comum quando nenhum editor foi configurado) | `Esc`, depois digite `:wq` e `Enter` |
| nano | `Ctrl+O`, `Enter` (confirma o nome do arquivo) e `Ctrl+X` |

> **⚠️ Se você apagar toda a mensagem e salvar,** o Git não conclui o merge: aparece `error: Empty commit message.` seguido de `Not committing merge; use 'git commit' to complete the merge.` O merge fica **pela metade**. Você tem duas saídas: `git commit` (abre o editor de novo, com a mensagem sugerida) para concluir, ou `git merge --abort` para desfazer tudo e voltar ao estado de antes do merge.

#### 🧪 Experimente agora: juntar a seção Sobre

```bash
git switch main
git merge feature/sobre
```

A `main` não andou desde que você criou a `feature/sobre`, então o Git só avança o ponteiro (**fast-forward**): nenhum editor abre. Abra o `index.html` no navegador: a seção Sobre agora está na `main`. Depois, limpe a branch:

```bash
git branch -d feature/sobre
```

> **💡 Por que juntar pelo terminal?** Aqui você é a única pessoa no projeto, então juntar direto serve para aprender o mecanismo. Em equipe, o caminho é o Pull Request (seção 03).

A `feature/contato` continua de fora, porque ainda parte do commit antigo da `main`. **Ela vai dar conflito**, e é isso que você vai resolver agora.

### 02 — Conflitos de merge: o que acontece na vida real

Quando duas pessoas editam a mesma linha do mesmo arquivo ao mesmo tempo, o Git não sabe qual versão escolher. Ele para e marca o conflito diretamente no arquivo:

```
<<<<<<< HEAD
function calcularDesconto(valor) {
    return valor * 0.15;
}
=======
function calcularDesconto(valor) {
    return valor * 0.20;
}
>>>>>>> feature/desconto
```

**Como resolver — passo a passo:**

1. Abra o arquivo e decida qual versão fica (ou combine as duas).
2. Remova os marcadores `<<<<<<<`, `=======` e `>>>>>>>`.
3. Salve o arquivo.
4. Rode `git add nome-do-arquivo`.
5. Rode `git commit`. O editor abre com uma mensagem padrão para o merge: salve e feche a aba (veja a seção 01).

> **Conflito não é erro — é normal.** Todo desenvolvedor experiente já resolveu centenas de conflitos. O Git apenas está pedindo que você tome uma decisão. Com prática, isso vira rotina.

#### 🧪 Experimente agora: o conflito do cartão de visita

Junte a `feature/contato`. Agora a `main` já tem a seção Sobre, e as duas branches mexeram na **mesma linha do `<nav>`**:

```bash
git merge feature/contato
```

O Git avisa que não conseguiu juntar tudo sozinho:

```text
Auto-merging index.html
CONFLICT (content): Merge conflict in index.html
Automatic merge failed; fix conflicts and then commit the result.
```

No Git em português, a mensagem aparece traduzida. Rode `git status` para ver a situação:

```text
On branch main
You have unmerged paths.
  (fix conflicts and run "git commit")
  (use "git merge --abort" to abort the merge)

Unmerged paths:
  (use "git add <file>..." to mark resolution)
	both modified:   index.html

no changes added to commit (use "git add" and/or "git commit -a")
```

O `index.html` aparece como `both modified` (modificado nos dois lados), e o próprio Git lembra as duas saídas: resolver e fazer o commit, ou desistir com `git merge --abort`. Na versão curta, `git status -s`, o arquivo aparece com `UU`, que significa "conflito não resolvido". Repare que só a linha do `<nav>` ficou pendente: a seção Contato do rodapé entrou sem problema, porque ninguém mais tinha mexido ali.

Abra o `index.html` e procure os marcadores:

```text
<<<<<<< HEAD
    <nav><a href="#inicio">Início</a> <a href="#sobre">Sobre</a></nav>
=======
    <nav><a href="#inicio">Início</a> <a href="#contato">Contato</a></nav>
>>>>>>> feature/contato
```

Aqui nenhuma das duas versões está errada: as duas estão certas, só que incompletas. A decisão é **juntar as duas**.

1. Troque o bloco inteiro, marcadores incluídos, por uma única linha:

```html
<nav><a href="#inicio">Início</a> <a href="#sobre">Sobre</a> <a href="#contato">Contato</a></nav>
```

No VS Code, aparecem botões acima do conflito, como **Accept Both Changes**; você também pode editar o texto à mão. Confirme que não sobrou nenhum `<<<<<<<`, `=======` ou `>>>>>>>`.

2. Marque o conflito como resolvido e conclua o merge. O editor abre com a mensagem `Merge branch 'feature/contato'`: salve e feche a aba (seção 01).

```bash
git add index.html
git commit
```

3. Limpe a branch, envie o resultado e confira o histórico:

```bash
git branch -d feature/contato
git push
git log --oneline --graph
```

**Resultado esperado:** o topo do grafo é um commit de merge (`Merge branch 'feature/contato'`) que une as duas linhas, e o site mostra os dois links no menu e as duas seções.

### 03 — Pull Requests: a forma profissional de colaborar

Em vez de fazer merge direto no terminal, o fluxo moderno em equipe usa **Pull Requests (PRs)**. Eles garantem que alguém revise o código antes de entrar na `main`.

**Fluxo completo de um Pull Request:**

1. Trabalhe na sua branch e faça os commits.
2. Envie para o GitHub: `git push origin feature/nome`
3. No GitHub, clique em **"Compare & pull request"**.
4. Escreva uma boa descrição do que foi feito e por quê.
5. Peça revisão a um colega (code review).
6. Após aprovação, faça o merge pelo GitHub.

> **✅ Vantagem do PR:** a branch principal fica sempre estável. Nenhum código entra na `main` sem ter sido revisado — isso é o que as melhores equipes do mercado fazem.

#### 🧪 Experimente agora: o seu primeiro Pull Request

Você é a única pessoa no projeto, então vai revisar o seu próprio PR. O objetivo é conhecer o fluxo.

1. Garanta que a `main` está no GitHub e crie a branch:

```bash
git push
git switch -c feature/rodape
```

2. No `index.html`, troque a linha `<p>Feito com Git e GitHub</p>` por `<p>Feito com Git e GitHub. Obrigado pela visita!</p>`, salve e envie a branch:

```bash
git add index.html
git commit -m "feat: agradece a visita no rodapé"
git push -u origin feature/rodape
```

3. No GitHub, aparece a faixa **Compare & pull request**. Clique nela, confira que a base é a `main`, escreva um título e uma descrição (o que mudou e por quê) e clique em **Create pull request**.
4. Na página do PR, abra a aba **Files changed** para ver a linha trocada. Quando estiver satisfeito, clique em **Merge pull request**, confirme com **Confirm merge** e depois clique em **Delete branch**.
5. De volta ao terminal:

```bash
git switch main
git pull
git branch -d feature/rodape
git log --oneline --graph
```

**Resultado esperado:** o topo do grafo tem o commit de merge criado pelo GitHub, com a mensagem `Merge pull request #1 from SEU-USUARIO/feature/rodape`, e a `feature/rodape` não existe mais, nem no seu computador nem no GitHub.

---

## Capítulo 7 — Trabalhando em Equipe e Open Source

### 01 — GitHub Flow: o fluxo recomendado para equipes

| # | Etapa |
|---|---|
| **1** | `main` sempre estável — nunca commite direto nela |
| **2** | Crie uma branch com nome claro: `feature/`, `bugfix/`, etc. |
| **3** | Faça commits pequenos e frequentes com mensagens claras |
| **4** | Abra um Pull Request com descrição do que foi feito |
| **5** | Aguarde o code review de um colega |
| **6** | Merge na `main` somente após aprovação |
| **7** | Delete a branch após o merge |

> **Por que este fluxo funciona?** É simples o suficiente para times pequenos, mas robusto o suficiente para times grandes. Empresas como GitHub, Basecamp e Shopify usam variações desse modelo.

### 02 — Fork + Pull Request: contribuindo em projetos de terceiros

Quando você não tem permissão para escrever diretamente em um repositório — como em projetos open source — o fluxo é via **Fork**.

**Passo a passo:**

1. Clique em **Fork** no GitHub (cria uma cópia do projeto na sua conta).

2. Clone o seu fork:

```bash
git clone https://github.com/SEU-USUARIO/projeto.git
```

3. Adicione o repositório original como **upstream**:

```bash
git remote add upstream https://github.com/DONO-ORIGINAL/projeto.git
```

4. Sempre atualize antes de trabalhar:

```bash
git pull upstream main
```

5. Crie sua branch, faça o trabalho e envie para o seu fork.

6. Abra um Pull Request do seu fork para o repositório original.

> **🧪 Na prática:** você vai fazer um fork de verdade no Exercício 11, no fim desta Parte.

### 03 — Comandos úteis para trabalho com forks

```bash
# Ver os remotos configurados
git remote -v

# Atualizar com o projeto original
git pull upstream main

# Enviar sua contribuição
git push origin feature/minha-contribuicao
```

> **`origin` vs `upstream`**
>
> - `origin` = o seu fork (você tem permissão de escrita)
> - `upstream` = o repositório original (somente leitura para você)
>
> Nunca tente dar push direto no `upstream`.

---

## 🧪 Prática da Parte 2

Hora de consolidar. Tente resolver os quatro exercícios **sem olhar** a solução, que está no **Apêndice D**.

### Exercício 02 — Branches no cartão de visita

**Situação:** você quer adicionar uma seção nova ao site sem mexer na `main` até ter certeza de que ela está pronta.

**Objetivo:** repetir sozinho o ciclo branch → commit → merge → limpeza.

**Sua missão:**

1. Crie a branch `feature/projetos`.
2. No `index.html`, dentro de `<main>`, abaixo da seção Sobre, acrescente uma seção **Projetos** (`id="projetos"`) com um `<h2>` e uma lista `<ul>` de dois itens.
3. Faça o commit na branch, com uma mensagem `feat:`.
4. Junte na `main`, apague a branch e envie para o GitHub.

**✅ Como saber que deu certo:**

- `git branch` lista só a `main`.
- `git log --oneline --graph` mostra o commit da seção na `main`.
- O merge foi **fast-forward** (nenhum editor abriu) e `git status -s` não mostra nada.

### Exercício 09 — Equipe com arquivos diferentes

**Situação:** duas pessoas do time trabalham no mesmo projeto ao mesmo tempo, mas em arquivos diferentes. Você vai interpretar as duas.

**Objetivo:** ver o Git juntar o trabalho sozinho, sem conflito.

**Preparação:** a sua pasta `treino-git` será a **Pessoa A**. Crie a **Pessoa B**, um segundo clone ao lado dela:

```bash
cd ..
git clone https://github.com/SEU-USUARIO/treino-git.git treino-git-b
```

**Sua missão:**

1. **Pessoa A** (`treino-git`): crie `feature/cores`, escureça a cor do rodapé no `style.css`, commite, junte na `main` e envie com `git push`.
2. **Pessoa B** (`treino-git-b`), **sem baixar nada ainda**: crie `feature/readme-b`, acrescente uma frase ao `README.md` e commite.
3. **Pessoa B**: volte para a `main`, rode `git pull` (isso traz o trabalho da A), junte a `feature/readme-b` e envie com `git push`.
4. **Pessoa A**: rode `git pull`.

**✅ Como saber que deu certo:**

- Na Pessoa B, o `git pull` só avança (fast-forward). Quem cria o **commit de merge automático** é o `git merge`: o editor abre com `Merge branch 'feature/readme-b'` (salve e feche) e não há nenhum conflito.
- Nas duas pastas, o `style.css` tem a mudança da A e o `README.md` tem a da B.
- `git log --oneline --graph` mostra as duas linhas se unindo.

### Exercício 10 — Conflito de verdade

**Situação:** as duas pessoas editaram a **mesma linha**, e a Pessoa B esqueceu de dar `git pull` antes de trabalhar. É o conflito mais comum do dia a dia.

**Objetivo:** viver o ciclo inteiro: push rejeitado, `git pull` com conflito e resolução.

**Preparação:** use as duas pastas do exercício anterior, ambas em dia com o GitHub.

**Sua missão:**

1. **Pessoa A**: troque o texto do parágrafo do rodapé por `Feito com Git e GitHub, versão da Pessoa A`, commite **direto na `main`** (de propósito, para simular o descuido) e envie.
2. **Pessoa B**, sem dar `git pull`: troque a **mesma linha** por `Feito com Git e GitHub, versão da Pessoa B`, commite e tente `git push`. Leia a mensagem do Git.
3. **Pessoa B**: rode `git pull` e resolva o conflito escolhendo um texto que una as duas versões.
4. **Pessoa B**: conclua com `git add`, `git commit` e `git push`. **Pessoa A**: rode `git pull`.

**✅ Como saber que deu certo:**

- O `git push` da B é **rejeitado** com `! [rejected] main -> main (fetch first)`.
- O `git pull` mostra `CONFLICT (content): Merge conflict in index.html`. Dessa vez, o marcador de baixo (`>>>>>>>`) traz o **código do commit** da Pessoa A, e não o nome de uma branch.
- Depois da resolução, o push passa e o `git log --oneline --graph` mostra as duas linhas se unindo.
- A Pessoa A recebe a linha combinada com o `git pull`.

### Exercício 11 — Fork + Pull Request de verdade

**Situação:** você quer fazer a sua primeira contribuição para um projeto open source real.

**Objetivo:** executar o fluxo completo (fork, clone, branch, commit, Pull Request) num projeto criado justamente para praticar: o **first-contributions**.

**Sua missão:**

1. Abra `github.com/firstcontributions/first-contributions` e clique em **Fork**.
2. Clone o **seu fork** (não o original) e entre na pasta.
3. Adicione o projeto original como `upstream` e confira com `git remote -v`.
4. Crie a branch `add-seu-nome`.
5. Abra o `Contributors.md` e adicione uma linha com o seu nome **no meio do arquivo** (nem no começo, nem no fim), no formato `- [Seu Nome](https://github.com/SEU-USUARIO)`. Dica: no VS Code, `Ctrl+G` leva a uma linha, por exemplo a 500.
6. Faça o commit com a mensagem `Add Seu Nome to Contributors list`, envie a branch para o **seu fork** e abra o Pull Request pelo botão **Compare & pull request**.

**✅ Como saber que deu certo:**

- `git remote -v` mostra dois remotos: `origin` (o seu fork) e `upstream` (o original).
- O Pull Request aparece em `firstcontributions/first-contributions`, esperando revisão.
- Quando o responsável fizer o merge, o seu nome entra no projeto e o GitHub avisa você.

> **💡 Boas maneiras:** faça **uma** contribuição. O projeto existe para isso, mas é de outras pessoas: siga o README de lá e seja cordial. Repare também que ele tem o próprio padrão de mensagem de commit (`Add ... to Contributors list`): em projeto alheio, siga o padrão do projeto.

### ✅ Checkpoint: faça sem consultar

Num terminal novo, sem abrir o livro, tente cada item. Se travar, volte ao trecho indicado.

| # | Desafio | Se travar, revise |
|---|---|---|
| 1 | Criar uma branch, commitar nela e voltar à `main` provando que a mudança **não** está lá | Capítulo 5, seção 04 |
| 2 | Fazer um merge e dizer se foi fast-forward ou merge commit, e por quê | Capítulo 6, seção 01 |
| 3 | Provocar um conflito, identificar os marcadores e concluir o merge | Capítulo 6, seção 02 |
| 4 | Abrir um Pull Request, fazer o merge pelo GitHub e atualizar a `main` local | Capítulo 6, seção 03 |
| 5 | Explicar a diferença entre `origin` e `upstream` | Capítulo 7, seção 03 |

---

## ✅ Fim da Parte 2

Você agora entende:

- Como usar branches para trabalhar em paralelo sem conflitos
- Como juntar trabalho com `git merge`
- Como identificar e resolver conflitos de merge
- Como colaborar de forma profissional usando Pull Requests
- Como contribuir em projetos open source usando Fork
- O GitHub Flow — fluxo padrão de equipes profissionais
- Construir seções do cartão de visita em branches paralelas
- Resolver um conflito de verdade, no `<nav>` do site, e no `git pull`
- Abrir, revisar e fazer o merge do seu primeiro Pull Request
- Fazer uma contribuição real, de fork a PR, num projeto open source

---

## Próximo passo

Vá para a **Parte 3 — Nível Profissional**, onde você vai aprender os comandos que os desenvolvedores experientes usam para desfazer erros, limpar histórico e trabalhar com confiança em projetos grandes. O seu cartão de visita vai servir de cobaia: você vai errar de propósito e consertar.
