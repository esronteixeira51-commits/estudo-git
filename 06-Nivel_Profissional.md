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

---

### 03 — cherry-pick: copiar um commit específico

Às vezes você quer trazer apenas um commit de outra branch — sem fazer merge de tudo:

```bash
# Copia o commit com aquele hash para a branch atual
git cherry-pick abc1234
```

> **📋 Cenário real:** sua branch de feature tem um bugfix que a `main` precisa urgente, mas a feature ainda não está pronta. Use `cherry-pick` para copiar só o commit do bugfix para a `main`, sem trazer o restante da feature.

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

> **🧪 Experimente agora** (no seu `treino-git`)
>
> ```bash
> # 1) Numa branch, faça uma mudança e commite
> git switch -c feature/patch-teste
> echo "Olá, patch!" >> README.md
> git add README.md
> git commit -m "docs: adiciona saudação ao README"
>
> # 2) Gere o patch desse commit numa pasta fora do projeto
> git format-patch -1 -o ../patches
>
> # 3) Volte à main e aplique o patch numa branch nova
> git switch main
> git switch -c teste-aplicar-patch
> git apply --check ../patches/0001-*.patch    # sem saída = pode aplicar
> git am ../patches/0001-*.patch
> ```
>
> **Resultado esperado:** o `git am` mostra `Applying: docs: adiciona saudação ao README` e `git log --oneline -1` exibe esse commit na branch `teste-aplicar-patch`, com a mesma mensagem e o mesmo autor. O nome do arquivo `.patch` ignora acentos, por isso o exercício usa `0001-*.patch`.
>
> **Limpeza (opcional):** `git switch main`, `git branch -D feature/patch-teste teste-aplicar-patch` e `rm -r ../patches`.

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

---

## Próximo passo

Vá para a **Parte 4 — Automação e Profissionalismo Avançado**, onde vamos aprender GitHub Actions — a ferramenta que faz testes, builds e deploys automáticos toda vez que você faz push.
