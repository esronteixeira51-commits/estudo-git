---
title: "Nível Profissional"
subtitle: "Comandos que separam quem usa Git de quem domina Git"
section: "Parte 3"
series: "Git & GitHub — Do zero ao nível profissional"
author: Esron
brand: Esron Tech Books
chapters:
  - "Capítulo 8 — Desfazendo Erros com Segurança"
  - "Capítulo 9 — Limpando e Reorganizando o Histórico"
  - "Capítulo 10 — Casos Reais e Soluções Comuns"
---

# Parte 3 — Nível Profissional

> *Comandos que separam quem usa Git de quem domina Git*

Você já sabe criar repositórios, fazer commits, trabalhar com branches e colaborar via Pull Requests.

Agora vamos entrar no território dos desenvolvedores experientes — aqueles que trabalham em empresas grandes, mantêm projetos com centenas de commits e precisam consertar problemas sem causar pânico no time.

> **⚠️ Atenção antes de começar:** os comandos desta parte são poderosos — e alguns são perigosos se usados sem entender. Vamos aprender cada um com calma, mostrando quando usar, quando evitar e quais são as alternativas seguras.

Nesta Parte, o seu **cartão de visita** vira cobaia: você vai errar de propósito e consertar. Tudo acontece numa **branch de laboratório**, para a `main` ficar sempre limpa. Crie-a agora:

```bash
cd treino-git
git switch main
git pull
git switch -c laboratorio
```

> **📌 Pré-requisito:** os experimentos usam o cartão de visita da Parte 2, com a seção **Sobre** e a lista de **Habilidades** do Exercício 01. Se você pulou o Exercício 01, faça-o antes de continuar. Se algo sair do controle, `git switch main` leva você de volta ao site limpo.

---

## Capítulo 8 — Desfazendo Erros com Segurança

Todo mundo comete erros. O Git foi feito para te ajudar a consertá-los sem desespero — desde que você use as ferramentas certas.

### 01 — git restore: desfaz mudanças nos arquivos

Use quando você editou arquivos mas ainda **não fez commit** e quer voltar ao estado do último commit:

```bash
# Desfazer alterações não commitadas em um arquivo específico
git restore index.html

# Desfazer tudo que ainda não foi commitado
git restore .
```

> **Quando usar:** você editou um arquivo, percebeu que foi pelo caminho errado e quer começar do zero. O `git restore` descarta as mudanças sem afetar o histórico.

> **⚠️ Sem volta:** o `git restore` descarta as mudanças **definitivamente**. Como elas nunca foram commitadas, não existem no histórico nem no `git reflog`. Antes de rodar `git restore .`, confira com `git status` e `git diff` o que será perdido. Arquivos novos, ainda não rastreados, não são afetados.

#### 🧪 Experimente agora: desfazer uma edição

1. No `index.html`, apague o seu nome de dentro do `<h1>` (deixe `<h1></h1>`) e salve.
2. Veja o que mudou e desfaça:

```bash
git diff
git restore index.html
git status -s
```

**Resultado:** o `git diff` mostra a linha com o seu nome (marcada com `-`) trocada pela linha vazia (marcada com `+`). Depois do `git restore`, o nome volta ao arquivo e o `git status -s` não mostra nada.

---

### 02 — git reset: desfaz commits

O `git reset` é mais poderoso — e mais delicado. Ele desfaz commits com três comportamentos diferentes:

| Modo | Desfaz commit? | Mantém no staging? | Mantém nos arquivos? |
|---|---|---|---|
| `--soft` | ✅ Sim | ✅ Sim | ✅ Sim |
| `--mixed` | ✅ Sim | ❌ Não | ✅ Sim |
| `--hard` | ✅ Sim | ❌ Não | ❌ Não ⚠️ |

```bash
# --soft: desfaz o commit, mantém tudo no staging
git reset --soft HEAD~1

# --mixed (padrão): desfaz o commit, tira do staging
git reset HEAD~1

# --hard: desfaz o commit E apaga as mudanças dos arquivos
git reset --hard HEAD~1
```

> **⚠️ Regra de ouro:** nunca use `--hard` se não tiver certeza absoluta do que está fazendo. Prefira sempre `--soft` ou `--mixed`. O que o `--hard` apaga, e se dá para recuperar, depende do que você perdeu:
>
> | O que você perdeu | Dá para recuperar? |
> |---|---|
> | Um **commit** (o `HEAD~1` que foi descartado) | ✅ Sim, pelo `git reflog` (seção 05) |
> | Mudanças **não commitadas** em arquivos rastreados | ❌ **Não.** Elas nunca entraram no histórico, então o reflog não as conhece |
> | Arquivos novos ainda não rastreados | Nem são tocados pelo `--hard`: continuam no disco |
>
> Na dúvida, faça um commit antes (pode ser temporário, como `wip: backup`). Commit entra no reflog; arquivo solto, não.

#### 🧪 Experimente agora: desfazer um commit que ainda não foi enviado

1. No `index.html`, troque o `<title>` por `Meu cartão de visita (TESTE)`, salve e faça o commit:

```bash
git add index.html
git commit -m "feat: ajusta o título"
```

2. Esse título era só um teste. Desfaça o commit **mantendo a mudança**:

```bash
git reset --soft HEAD~1
git status -s
```

O `git status -s` mostra `M  index.html`, com o `M` na **primeira** coluna: a mudança voltou para a staging area, pronta para um novo commit.

3. Troque o título para um que você prefira (por exemplo, `Cartão de visita de Seu Nome`), salve e refaça o commit:

```bash
git add index.html
git commit -m "feat: ajusta o título do site"
git log --oneline
```

**Resultado:** o log mostra um único commit do título (o do TESTE sumiu do histórico) e o arquivo tem o título final.

---

### 03 — git revert: a forma segura para commits já publicados

Quando um commit já foi enviado ao GitHub (`git push`), use `git revert` — ele cria um novo commit que desfaz o anterior, **sem apagar o histórico**:

```bash
# Desfaz o último commit criando um novo commit de reversão
git revert HEAD

# Desfaz um commit específico pelo hash
git revert abc1234
```

> **`git reset` vs `git revert`**
>
> - Use `git reset` para commits que ainda **não foram compartilhados**.
> - Use `git revert` para commits que já **estão no repositório remoto**.
>
> Essa distinção evita dor de cabeça no time.

#### 🧪 Experimente agora: desfazer um commit que já foi enviado

1. No `index.html`, troque o texto do parágrafo do rodapé por `Feito por engano`, faça o commit e **envie a branch de laboratório**:

```bash
git add index.html
git commit -m "feat: muda o texto do rodapé"
git push -u origin laboratorio
```

2. O commit já está no GitHub, então nada de `reset`: use o `revert`.

```bash
git revert HEAD
git push
git log --oneline
```

O editor abre com a mensagem pronta, `Revert "feat: muda o texto do rodapé"`: salve e feche a aba (Capítulo 6, seção 01).

**Resultado:** o log mostra os dois commits, o original e o de reversão. O rodapé volta ao texto de antes, e o histórico continua honesto: ninguém que já tenha baixado o projeto precisa corrigir nada.

---

### 04 — git stash: guardar trabalho temporariamente

Útil quando você precisa trocar de branch mas ainda não quer commitar o que está fazendo:

```bash
git stash          # guarda as mudanças em um "bolso" temporário
git stash list     # lista todos os stashes salvos
git stash pop      # aplica o último stash e remove da lista
git stash apply    # aplica sem remover da lista
```

> **📋 Cenário real:** você está no meio de uma feature quando alguém pede para corrigir um bug urgente em outra branch. Faça `git stash`, troque de branch, resolva o bug, volte e rode `git stash pop`. Seu trabalho estará intacto.

#### 🧪 Experimente agora: guardar uma edição pela metade

1. No `index.html`, logo abaixo do parágrafo `Este é o meu primeiro projeto com Git.`, acrescente (**sem commitar**) a linha `<p>Também falo inglês.</p>` e salve. O `git status -s` mostra ` M index.html`, com o `M` na segunda coluna: a mudança ainda está fora da staging area.
2. De repente, você precisa olhar a `main`. Guarde a edição no "bolso" e troque de branch:

```bash
git stash
git status -s
git stash list
git switch main
```

A pasta fica limpa (`git status -s` não mostra nada) e a lista mostra `stash@{0}`.

3. Volte para a branch de laboratório e recupere a edição:

```bash
git switch laboratorio
git stash pop
git status -s
```

**Resultado:** a linha reaparece no `index.html` e o `git stash list` fica vazio. Para não sujar o site, descarte a edição de teste com `git restore index.html`.

---

### 05 — git reflog: o maior salva-vidas do Git

Se você "perdeu" um **commit**, fez reset errado ou algo deu muito errado, o reflog é sua última linha de defesa:

```bash
git reflog
git reflog --oneline
```

O reflog mostra **tudo que você fez recentemente** — mesmo commits que não aparecem mais no `git log`. Para recuperar um estado anterior:

```bash
# Opção mais segura: cria uma branch apontando para o commit "perdido",
# sem mexer nos arquivos que você tem agora
git branch recuperado abc1234

# Ou volte a branch atual para ele (cuidado: --hard descarta mudanças não commitadas)
git reset --hard abc1234
```

**Exemplo real:** você rodou `git reset --hard HEAD~1` e o commit `feat: adiciona rodape` sumiu do `git log`. O reflog ainda o guarda:

```text
$ git log --oneline
9fd3957 feat: adiciona login
29ff369 feat: pagina inicial

$ git reflog
9fd3957 (HEAD -> main) HEAD@{0}: reset: moving to HEAD~1
83bdca2 HEAD@{1}: commit: feat: adiciona rodape        <- o commit "perdido"
9fd3957 HEAD@{2}: commit: feat: adiciona login
29ff369 HEAD@{3}: commit (initial): feat: pagina inicial

$ git branch recuperado 83bdca2      # ou: git reset --hard HEAD@{1}
```

> **✅ O reflog salva commits:** ele guarda cada posição do `HEAD` por **90 dias** (`gc.reflogExpire`). Para commits que ficaram "soltos", sem nenhuma branch apontando para eles (como o do exemplo acima), o prazo é de **30 dias** (`gc.reflogExpireUnreachable`). Antes de entrar em pânico por um reset ou rebase errado, consulte o reflog primeiro.

> **⚠️ O que o reflog NÃO salva:**
>
> - **Mudanças que nunca foram commitadas.** Se você editou um arquivo e rodou `git restore .` ou `git reset --hard`, não há nada no reflog para devolver.
> - **Commits de outro computador ou de um clone novo.** O reflog é local: ele não vai para o GitHub.
>
> *Último recurso:* se o arquivo chegou a passar por `git add`, o Git guardou o conteúdo, e `git fsck --lost-found` pode achá-lo em `.git/lost-found/other/` (só o conteúdo, sem o nome do arquivo, e só até o `git gc` limpar, cerca de 2 semanas depois). Não conte com isso: na dúvida, faça commit.

#### 🧪 Experimente agora: recuperar um commit "perdido"

1. Crie uma seção nova e faça o commit. No `index.html`, logo abaixo da seção Sobre, acrescente:

```html
<section id="idiomas">
  <h2>Idiomas</h2>
  <p>Português e inglês básico.</p>
</section>
```

```bash
git add index.html
git commit -m "feat: adiciona seção de idiomas"
```

2. Agora o "acidente": jogue o commit fora com `--hard`.

```bash
git reset --hard HEAD~1
```

A seção sumiu do arquivo e do `git log`.

3. O reflog ainda sabe onde o commit está:

```bash
git reflog
```

```text
afe9e94 (HEAD -> laboratorio) HEAD@{0}: reset: moving to HEAD~1
ced0e02 HEAD@{1}: commit: feat: adiciona seção de idiomas
afe9e94 HEAD@{2}: checkout: moving from main to laboratorio
```

4. Traga o commit de volta:

```bash
git reset --hard HEAD@{1}
```

**Resultado:** o Git avisa que o `HEAD` voltou ao commit `feat: adiciona seção de idiomas` (a mensagem aparece em inglês, ou traduzida no Git em português). A seção está de volta no arquivo e no log. Os códigos serão diferentes no seu repositório. Mantenha esse commit: os próximos experimentos continuam em cima dele.

---

## Capítulo 9 — Limpando e Reorganizando o Histórico

Aqui entram os comandos mais poderosos — e os mais perigosos — do Git. Use-os com consciência.

### 01 — Interactive Rebase: o rei da limpeza

O `rebase -i` (interactive rebase) permite reorganizar, combinar, renomear e remover commits antes de compartilhar seu trabalho:

```bash
# Reorganizar os últimos 5 commits interativamente
git rebase -i HEAD~5
```

Um editor de texto abre com a lista dos commits. Para cada um, você escolhe o que fazer:

| Comando | O que faz |
|---|---|
| `pick` | Mantém o commit como está |
| `reword` | Mantém o commit, mas abre o editor para mudar a mensagem |
| `squash` | Junta este commit com o anterior, combinando as mensagens |
| `fixup` | Junta com o anterior, mas descarta a mensagem deste commit |
| `drop` | Remove o commit completamente do histórico |
| `edit` | Para a execução neste commit para que você possa editá-lo |

> **⚠️ Regra fundamental do rebase:** nunca faça rebase em branches que já foram compartilhadas com o time (como a `main` ou branches que outros já clonaram). O rebase reescreve o histórico — isso causa conflitos sérios para quem estiver usando a mesma branch.

> **💡 Quando usar o rebase:** use **antes de abrir um Pull Request** para deixar o histórico limpo e legível. Use apenas em branches que **ainda não foram compartilhadas** com o time.

#### 🧪 Experimente agora: juntar vários commits em um

Quando você trabalha, é normal fazer commits como `wip` ("work in progress", trabalho em andamento). Antes de compartilhar, vale juntá-los num só. Os quatro commits abaixo só existem no seu computador (o último `push` foi no experimento do `revert`), então você pode reescrevê-los com segurança.

1. Faça quatro commits bagunçados. Para cada linha da tabela, acrescente um item `<li>` ao fim da lista de Habilidades no `index.html`, salve e commite (`git add index.html` e `git commit -m "..."`):

| Item novo | Mensagem do commit |
|---|---|
| `<li>HTML</li>` | `wip` |
| `<li>CSS</li>` | `wip 2` |
| `<li>Linux</li>` | `arruma lista` |
| `<li>Bash</li>` | `wip final` |

2. Confira o histórico e abra o rebase interativo nos 4 últimos commits:

```bash
git log --oneline
git rebase -i HEAD~4
```

O editor abre com os commits na ordem **inversa** à do `git log`: o mais antigo fica em cima.

```text
pick 792e170 wip
pick 9ab7288 wip 2
pick 85222f5 arruma lista
pick 1b9fc9c wip final

# Rebase ced0e02..1b9fc9c onto ced0e02 (4 commands)
#
# (abaixo, o Git lista em comentários os comandos disponíveis)
```

3. Mantenha o primeiro como `pick` e troque os outros três por `squash`:

```text
pick 792e170 wip
squash 9ab7288 wip 2
squash 85222f5 arruma lista
squash 1b9fc9c wip final
```

Salve e feche a aba. O Git abre o editor de novo, com as quatro mensagens juntas. Apague tudo, escreva uma só e salve:

```text
feat: adiciona habilidades à lista
```

4. Confira:

```bash
git log --oneline
```

**Resultado:** os quatro `wip` viraram um único commit, `feat: adiciona habilidades à lista`, e a lista no arquivo continua com os quatro itens novos. Os códigos dos commits mudaram, porque o rebase cria commits novos. Por isso a regra: só reescreva commits que ainda **não foram enviados**.

> **🛟 Saída de emergência:** se o rebase embolar no meio (um conflito, uma edição errada), rode `git rebase --abort`. Ele cancela tudo e devolve a branch exatamente ao estado de antes de você começar.

---

### 02 — git commit --amend: corrigir o último commit

Errou a mensagem do último commit ou esqueceu de incluir um arquivo? O `--amend` resolve:

```bash
# Abre o editor para mudar a mensagem (ou adicionar arquivos staged)
git commit --amend

# Adiciona arquivos sem mudar a mensagem
git commit --amend --no-edit
```

> **⚠️ Atenção:** assim como o rebase, o `--amend` reescreve o commit. Use apenas se o commit **ainda não foi enviado ao GitHub**.

#### 🧪 Experimente agora: corrigir a mensagem do último commit

1. Acrescente `<li>Python</li>` ao fim da lista de Habilidades, salve e commite com uma mensagem com erro de digitação:

```bash
git add index.html
git commit -m "feat adciona python"
git log --oneline -1
```

2. Corrija a mensagem:

```bash
git commit --amend -m "feat: adiciona Python às habilidades"
git log --oneline -1
```

**Resultado:** o log mostra o commit com a mensagem certa e com **outro código**: o `--amend` cria um commit novo no lugar do antigo.

---

### 03 — cherry-pick: copiar um commit específico

Às vezes você quer trazer apenas um commit de outra branch — sem fazer merge de tudo:

```bash
# Copia o commit com aquele hash para a branch atual
git cherry-pick abc1234
```

> **📋 Cenário real:** sua branch de feature tem um bugfix que a `main` precisa urgente, mas a feature ainda não está pronta. Use `cherry-pick` para copiar só o commit do bugfix para a `main`, sem trazer o restante da feature.

#### 🧪 Experimente agora: copiar só o conserto

1. Crie uma branch de feature a partir da `main`, com dois commits: uma seção nova (ainda inacabada) e um conserto pequeno.

```bash
git switch main
git switch -c feature/hobbies
```

No `index.html`, logo abaixo da seção Sobre, acrescente:

```html
<section id="hobbies">
  <h2>Hobbies</h2>
  <p>Escreva aqui o que você gosta de fazer.</p>
</section>
```

```bash
git add index.html
git commit -m "feat: adiciona seção de hobbies"
```

Agora o conserto: troque a frase `Este é o meu primeiro projeto com Git.` por `Este é o meu primeiro projeto com Git e GitHub.`, salve e commite:

```bash
git add index.html
git commit -m "fix: corrige a frase de apresentação"
git log --oneline -3
```

Anote o código do commit `fix:`, o primeiro da lista.

2. A branch de laboratório precisa só do conserto, não da seção inacabada:

```bash
git switch laboratorio
git cherry-pick <código-do-commit-fix>
git log --oneline -2
```

**Resultado:** a `laboratorio` ganha um commit `fix: corrige a frase de apresentação` com **outro código** (é uma cópia). A frase está corrigida, e a seção de hobbies **não** veio junto.

---

### 04 — Patch: levando mudanças em um arquivo

Um **patch** é um arquivo de texto que descreve uma mudança: quais linhas saíram e quais entraram. Em vez de depender do GitHub, você manda só esse arquivo (por e-mail, chat ou pendrive) e a outra pessoa aplica no próprio computador. Esse era o fluxo "antes do GitHub" que vimos na história do início do livro, e ele continua em uso: o kernel do Linux, por exemplo, ainda recebe contribuições por e-mail com `git send-email`.

> **📋 Cenário real:** você corrigiu um bug num projeto em que não tem permissão de escrita, ou o outro computador está sem internet, ou um colega pediu "me manda a correção". Um patch resolve os três casos, sem fork, sem branch remota e sem Pull Request.

#### Criando um patch

| Comando | O que gera | Leva autor e mensagem? |
|---|---|---|
| `git diff --staged > nome.patch` | As mudanças que **ainda não foram commitadas** | Não |
| `git format-patch` | **Um arquivo por commit** | Sim |

```bash
# A) Mudanças ainda não commitadas
git add .                            # inclui também os arquivos novos
git diff --staged > correcao.patch

# B) Commits que você já fez
git format-patch -1                  # o último commit → 0001-mensagem-do-commit.patch
git format-patch -3                  # os 3 últimos commits → 3 arquivos numerados
git format-patch main                # todos os commits da sua branch que a main ainda não tem
git format-patch -1 -o ../patches    # igual ao primeiro, mas salva na pasta ../patches
```

> **⚠️ Pegadinha:** o `git diff` comum não mostra arquivos novos (ainda não rastreados). Se você criou um arquivo e o patch saiu sem ele, faltou o `git add`. Por isso o bloco A usa `git diff --staged`.

#### Aplicando um patch

Antes de aplicar, **olhe** o que ele faz. Nenhum destes dois comandos altera seus arquivos:

```bash
git apply --stat correcao.patch     # resumo: arquivos afetados e linhas mudadas
git apply --check correcao.patch    # testa se aplicaria sem erro (sem saída = pode aplicar)
```

Depois escolha o comando conforme a origem do patch:

| Comando | Resultado | Use quando |
|---|---|---|
| `git apply correcao.patch` | Altera os arquivos, **sem criar commit**. Você revisa e commita | O patch veio de `git diff`, ou você quer escrever a sua própria mensagem |
| `git am 0001-*.patch` | **Cria o commit**, mantendo autor, data e mensagem originais | O patch veio de `git format-patch` |

```bash
git apply correcao.patch
git add .
git commit -m "fix: aplica correção recebida por patch"

git am ../patches/*.patch           # vários patches, em ordem numérica
```

> **🔒 Segurança:** um patch é só texto, então abra e leia antes de aplicar. Nunca aplique um patch de origem desconhecida sem ler: ele pode alterar qualquer arquivo do projeto, inclusive scripts e workflows.

#### Quando o patch não aplica

Se o código mudou desde que o patch foi gerado, aparece:

```text
error: patch failed: README.md:5
error: README.md: patch does not apply
```

Nada foi alterado ainda. Você tem duas saídas:

- **`git apply --3way correcao.patch`** (ou `git am --3way`): tenta uma mesclagem de 3 vias e, se não der, deixa **marcadores de conflito** no arquivo (`<<<<<<< ours` … `>>>>>>> theirs`). Resolva como no Capítulo 6: edite, `git add` e `git commit`. Isso exige que o seu repositório conheça o histórico de onde o patch saiu (o mesmo projeto, atualizado).
- **Pedir um patch novo** para quem o gerou, a partir da versão atual do projeto.

Quando o `git am` para no meio de uma série, ele mostra `Patch failed at 0001 ...` e três saídas:

| Comando | O que faz |
|---|---|
| `git am --continue` | Segue em frente depois de você resolver o conflito e dar `git add` |
| `git am --skip` | Pula este patch |
| `git am --abort` | Desfaz tudo e volta ao estado de antes do `git am` |

> **💡 Dica:** se um `git am` travou e você não sabe o que fazer, `git am --abort` devolve o repositório exatamente como estava.

#### 🧪 Experimente agora: levar a seção Idiomas para o "outro computador"

Você vai mandar o commit da seção Idiomas **sem usar o GitHub**, para a pasta `treino-git-b` (a Pessoa B do Exercício 09). Se você não a tem mais, crie-a ao lado da `treino-git`: `git clone https://github.com/SEU-USUARIO/treino-git.git treino-git-b`.

1. Na `treino-git`, na branch `laboratorio`, descubra o código do commit da seção Idiomas e gere o patch numa pasta **fora do projeto**:

```bash
git log --oneline
git format-patch -1 <código-do-commit-idiomas> -o ../patches
```

2. Na `treino-git-b`, atualize a `main` e aplique o patch numa branch nova:

```bash
cd ../treino-git-b
git switch main
git pull
git switch -c recebido-por-patch
git apply --check ../patches/0001-*.patch
git am ../patches/0001-*.patch
git log --oneline -2
```

**Resultado:** o `git apply --check` não escreve nada (pode aplicar). O `git am` mostra `Applying: feat: adiciona seção de idiomas`, e o `git log` exibe esse commit na `recebido-por-patch`, com a mesma mensagem e o mesmo autor. Abra o `index.html` da `treino-git-b` no navegador: a seção Idiomas está lá.

> O nome do arquivo `.patch` ignora os acentos, por isso o `0001-*.patch`. A pasta `../patches` fica fora do projeto de propósito: se o arquivo ficasse dentro, o `git add` poderia incluí-lo num commit.

---

## Capítulo 10 — Casos Reais e Soluções Comuns

Aqui resolvemos os problemas que aparecem de verdade no dia a dia — aqueles que ninguém ensina na teoria mas todo mundo encontra na prática.

### 01 — Mapa de problemas e soluções

| Problema | Solução rápida |
|---|---|
| Remote errado configurado | `git remote set-url origin <nova-url>` |
| PC formatado / novo computador | `git clone <url>` → configurar nome e e-mail |
| `main` vs `master` divergindo | `git merge main --allow-unrelated-histories` |
| Commit já enviado ao GitHub | `git revert <hash>` → `git push` (seguro) |
| Precisa desfazer push (urgente) | `git reset --hard` → `git push --force-with-lease` |

---

### 02 — main vs master: unificando históricos divergentes

Situação comum: o GitHub criou a branch `main` e você tem `master` localmente (ou vice-versa), e os históricos não se conectam:

```bash
git switch master
git merge main --allow-unrelated-histories
git push origin master

# Se quiser remover a branch main do remoto após a unificação
git push origin --delete main
```

**Como evitar:** quando o projeto nasce no seu computador, crie o repositório no GitHub **vazio**, sem README (Capítulo 3). Quando ele nasce no GitHub, use `git clone`.

**Migrando um repositório seu de `master` para `main`:**

1. No GitHub, abra a lista de branches do repositório, abra o menu ao lado de `master` e clique em **Rename branch**. Digite `main`. O GitHub atualiza sozinho as proteções de branch e os pull requests abertos.
2. No seu computador, atualize o clone:

```bash
git branch -m master main
git fetch origin
git branch -u origin/main main
git remote set-head origin -a
```

> **⚠️ Se mais pessoas usam o repositório,** cada uma precisa rodar esses mesmos quatro comandos depois da renomeação (o GitHub mostra esse aviso na página inicial do repositório). Workflows do GitHub Actions que citam `branches: [master]` também precisam ser atualizados.

---

### 03 — Removendo um commit já enviado ao GitHub

**Opção segura — recomendada para branches compartilhadas:**

```bash
git revert abc1234
git push origin main
```

**Opção de força — apenas em emergências, avise o time antes:**

```bash
git reset --hard HEAD~1
git push origin main --force-with-lease
```

> **⚠️ Sobre o force push:** o `--force-with-lease` é a versão mais segura do `--force` — ele falha se alguém tiver feito push depois de você, evitando sobrescrever trabalho alheio. Mesmo assim, force push em branches compartilhadas deve ser **comunicado ao time antes** de executar.

---

### 04 — Corrigindo o remote errado

```bash
# Ver qual remote está configurado
git remote -v

# Trocar a URL do origin
git remote set-url origin https://github.com/SEU-USUARIO/novo-repo.git
```

---

### 05 — PC formatado ou dois computadores

1. No computador novo, clone o repositório: `git clone <url>`
2. Configure novamente seu nome e e-mail (`git config --global`).
3. Continue trabalhando normalmente — todo o histórico estará lá.

> **💡 Dica profissional:** sempre prefira `git revert` em branches compartilhadas. Use force push só quando realmente necessário e avise o time com antecedência. Repositórios são colaborativos — comunicação é tão importante quanto os comandos.

---

## 🧹 Limpeza da branch de laboratório

Terminou os experimentos? Volte para a `main` e apague as branches de teste, a do computador e a do GitHub:

```bash
git switch main
git branch -D laboratorio feature/hobbies
git push origin --delete laboratorio
```

Repare no `-D` com letra **maiúscula**: o `git branch -d` recusa apagar a `laboratorio` (ele avisa que a branch "não foi totalmente mesclada"), porque ela nunca foi juntada na `main`. Aqui isso é de propósito, então o `-D` é o comando certo.

Na `treino-git-b`, apague a branch de teste e a pasta do patch:

```bash
cd ../treino-git-b
git switch main
git branch -D recebido-por-patch
rm -r ../patches
```

---

## 🧪 Prática da Parte 3

Tente resolver os cinco exercícios **sem olhar** a solução, que está no **Apêndice D**. O 03 usa o cartão de visita. Os outros quatro (04, 06, 07 e 08) são **laboratórios**: simulam situações quebradas de propósito, em pastas ou repositórios de teste.

### Exercício 03 — Desfazendo um erro no meio do histórico

**Situação:** você fez três commits no cartão de visita e **já os enviou** ao GitHub. O do meio estava errado.

**Objetivo:** desfazer só o commit errado, sem perder os outros e sem reescrever o histórico.

**Sua missão:**

1. A partir da `main`, crie a branch `lab-erro` e faça três commits, nesta ordem: **(a)** uma seção **Idiomas**; **(b)** o seu nome no `<h1>` trocado por `TESTE TESTE`; **(c)** uma seção **Hobbies**. Todos com mensagem `feat:`.
2. Envie a branch para o GitHub.
3. Desfaça **só o commit (b)**, mantendo o (a) e o (c).
4. Responda: por que um `git reset --hard` não serviria aqui?

**✅ Como saber que deu certo:**

- `git log --oneline` mostra quatro commits novos, o último deles um `Revert "..."`.
- O `<h1>` voltou ao seu nome, e as seções Idiomas e Hobbies continuam no arquivo.
- O `git push` funcionou **sem** `--force`.

### Exercício 04 — Simulando main vs master

**Situação:** dois históricos completamente separados, um problema comum ao conectar um repositório local ao GitHub.

**Objetivo:** aprender a juntar históricos não relacionados com `--allow-unrelated-histories`.

**Sua missão:** numa pasta de teste, crie um repositório com um commit na `master`, crie uma branch `main` **sem relação** com ela (`git checkout --orphan`) com outro commit, e junte as duas. O passo a passo, com o erro esperado, está no Apêndice D.

**✅ Como saber que deu certo:** o merge comum recusa com `refusing to merge unrelated histories`, e o merge com `--allow-unrelated-histories` conclui, com os arquivos das duas branches na pasta.

### Exercício 06 — Corrigindo o remote errado

**Situação:** o seu repositório local aponta para uma URL errada no GitHub.

**Objetivo:** identificar e corrigir um remote configurado incorretamente.

**Sua missão:**

1. No GitHub, crie um repositório **vazio** chamado `lab-remote`.
2. Numa pasta de teste, crie um repositório com um arquivo e um commit.
3. Conecte-o com a URL **com um erro de digitação** (`lab-remtoe`) e tente `git push -u origin main`. Leia o erro.
4. Corrija o remote e envie de novo.

**✅ Como saber que deu certo:**

- O primeiro `push` falha com a mensagem de repositório não encontrado (`Repository not found`).
- `git remote -v` mostra a URL correta depois da correção.
- O segundo `push` funciona, e `git status -sb` mostra `## main...origin/main`.

### Exercício 07 — PC formatado: recuperando o projeto

**Situação:** o seu computador foi formatado e você precisa retomar o trabalho de onde parou.

**Objetivo:** recuperar um projeto a partir do GitHub e entender **o que volta e o que não volta**.

**Sua missão:**

1. Na `treino-git`, faça um commit de teste **e não o envie** (de propósito).
2. Simule o computador novo: clone a `treino-git` do GitHub para uma pasta nova, `treino-git-novo-pc`.
3. Compare o clone com a pasta original.

**✅ Como saber que deu certo:**

- `git log --oneline` no clone mostra todo o histórico que foi enviado ao GitHub.
- `git status -s` no clone não mostra nada.
- O commit de teste, que você **não** enviou, **não** está no clone.

### Exercício 08 — Dois computadores, um projeto

**Situação:** você trabalha no mesmo projeto em casa e no trabalho e precisa mantê-los sincronizados. A `treino-git` será a **Casa**, e a `treino-git-b`, o **Trabalho**.

**Objetivo:** praticar o fluxo **pull → trabalhar → push** entre dois ambientes, com uma branch compartilhada.

**Sua missão:**

1. **Casa:** crie a branch `feature/tarefa-do-dia`, acrescente `Linux` à lista de Habilidades, commite e envie com `git push -u origin feature/tarefa-do-dia`.
2. **Trabalho:** baixe as novidades (`git fetch`), mude para a mesma branch, acrescente `Bash` à lista, commite e envie.
3. **Casa:** traga o trabalho com `git pull`.

**✅ Como saber que deu certo:**

- No Trabalho, `git branch -vv` mostra a branch ligada a `origin/feature/tarefa-do-dia`.
- Na Casa, o `git pull` apenas avança (fast-forward), sem conflito.
- Nas duas pastas, a lista tem os dois itens, `Linux` e `Bash`.

### ✅ Checkpoint: faça sem consultar

Num terminal novo, sem abrir o livro, tente cada item. Se travar, volte ao trecho indicado.

| # | Desafio | Se travar, revise |
|---|---|---|
| 1 | Explicar quando usar `reset` e quando usar `revert` | Capítulo 8, seção 03 |
| 2 | Guardar uma edição pela metade com `stash` e recuperá-la | Capítulo 8, seção 04 |
| 3 | Recuperar um commit jogado fora com `reset --hard`, usando o `reflog` | Capítulo 8, seção 05 |
| 4 | Juntar três commits `wip` em um com `rebase -i` e explicar por que isso não vale para commits já enviados | Capítulo 9, seção 01 |
| 5 | Gerar o patch de um commit e aplicá-lo em outro clone com `git am` | Capítulo 9, seção 04 |

---

## ✅ Fim da Parte 3

**Você já não é mais um iniciante.** Você está no nível intermediário-avançado.

Você agora domina:

- Desfazer erros com segurança usando `git restore`, `git reset` e `git revert`
- Guardar trabalho temporário com `git stash`
- Recuperar commits "perdidos" com `git reflog`
- Limpar e reorganizar o histórico com interactive rebase
- Corrigir o último commit com `git commit --amend`
- Copiar commits específicos entre branches com `cherry-pick`
- Criar e aplicar patches com `git diff`, `git format-patch`, `git apply` e `git am`
- Resolver problemas reais: `main` vs `master`, remote errado, force push e mais
- Errar de propósito no cartão de visita e consertar, numa branch de laboratório

---

## Próximo passo

Vá para a **Parte 4 — Automação e Profissionalismo Avançado**, onde vamos aprender GitHub Actions — a ferramenta que faz testes, builds e deploys automáticos toda vez que você faz push. O seu cartão de visita vai ganhar um robô: um workflow que valida o HTML e publica o site sozinho.
