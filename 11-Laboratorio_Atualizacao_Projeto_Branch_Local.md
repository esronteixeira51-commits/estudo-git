---
title: "Laboratório Extra — Atualização de um Projeto Existente com uma Branch Local"
subtitle: "Do desenvolvimento independente à integração na main e publicação no GitHub"
section: "Laboratório complementar"
series: "Git & GitHub — Do zero ao nível profissional"
author: Esron
brand: Esron Tech Books
---

# Laboratório Extra — Atualizando um Projeto Existente com uma Branch Local

> *Um fluxo real de manutenção: preservar a versão estável, desenvolver uma atualização em paralelo e integrá-la ao projeto publicado.*

## Objetivo

Neste laboratório, você vai simular uma situação muito comum: existe um projeto que já foi desenvolvido e publicado no GitHub, mas você precisa preparar uma atualização significativa sem trabalhar diretamente na branch principal.

A atualização será desenvolvida em uma **branch local independente**. Quando estiver pronta, você vai publicá-la no GitHub, comparar seu histórico com a `main`, integrar as alterações e atualizar o repositório remoto.

Este exercício complementa os capítulos de branches, merge e sincronização. Aqui, o foco não é criar um projeto do zero nem necessariamente trabalhar em equipe: é **atualizar um projeto que já existe**.

## Cenário

Imagine que você terminou a versão 1.0 de um projeto. Ela está publicada no GitHub e a branch `main` representa a versão estável.

Agora você preparou uma versão melhorada, com novos conteúdos, correções e reorganização de arquivos. O trabalho foi feito em uma branch local chamada `melhoria-v1`.

A situação inicial é:

- `main`: representa a versão estável publicada.
- `melhoria-v1`: contém a atualização completa, ainda desenvolvida localmente.
- `origin/main`: representa a versão principal que está no GitHub.
- `origin/melhoria-v1`: ainda não existe, pois a branch de atualização é apenas local.

O objetivo é levar a atualização para a `main` e publicar o resultado no GitHub sem perder o histórico.

## Visão geral do fluxo

```text
Projeto existente
       |
       v
Branch local: melhoria-v1
       |
       | desenvolvimento + commits
       v
Revisão da atualização
       |
       | git push -u origin melhoria-v1
       v
Branch publicada: origin/melhoria-v1
       |
       | comparação com main
       v
Integração na main (fast-forward, se possível)
       |
       | git push origin main
       v
GitHub atualizado
```

---

## Etapa 1 — Conferir o repositório antes de começar

Entre na pasta do projeto:

```bash
cd caminho/para/seu-projeto
```

Confira se você está no repositório correto e veja o estado dos arquivos:

```bash
git status
git branch -vv
git remote -v
```

Esses comandos permitem verificar:

- em qual branch você está;
- quais branches locais existem;
- quais branches acompanham referências remotas;
- qual endereço está configurado como `origin`;
- se existem arquivos modificados ou não commitados.

**Atenção:** não comece a integração com alterações pendentes na pasta de trabalho. Primeiro entenda o que está modificado e faça os commits necessários ou guarde o trabalho de forma consciente.

O estado ideal para continuar é:

```text
nothing to commit, working tree clean
```

## Etapa 2 — Criar ou identificar a branch de atualização

Se você ainda vai começar a atualização, crie uma branch a partir da versão atual da `main`:

```bash
git switch main
git pull --ff-only origin main
git switch -c melhoria-v1
```

O que cada comando faz:

| Comando | Função |
|---|---|
| `git switch main` | Muda para a branch principal local. |
| `git pull --ff-only origin main` | Atualiza a `main` local somente se a atualização puder ser feita por avanço simples. |
| `git switch -c melhoria-v1` | Cria a branch de atualização e muda para ela. |

Agora faça as alterações do projeto nessa branch. Registre o trabalho em commits:

```bash
git add .
git commit -m "feat: prepara atualização do projeto"
```

Você pode fazer quantos commits forem necessários. O importante é manter o histórico compreensível.

### E se a atualização já estiver pronta em uma branch local?

Esse é o cenário deste laboratório. Você pode já ter trabalhado em uma branch local, ou ela pode ter sido criada a partir de um commit que ainda não está apontado pela `main`.

Nesse caso, **não crie outra branch nem copie os arquivos manualmente**. Identifique a branch existente:

```bash
git branch -vv
git switch melhoria-v1
git status
```

Confirme que os commits da atualização estão nela e que a pasta de trabalho está limpa.

> Uma branch local não precisa ter uma branch remota correspondente. Ela pode existir e conter vários commits antes de ser publicada no GitHub.

## Etapa 3 — Atualizar as referências remotas

Antes de publicar ou integrar, consulte o estado atual do GitHub:

```bash
git fetch origin
```

O `fetch` baixa as informações mais recentes do remoto e atualiza as referências como `origin/main`. Ele **não mistura automaticamente** essas alterações com seus arquivos locais.

Confira as branches:

```bash
git branch -a
```

Você deverá identificar a `main` local, a branch de atualização e as referências remotas disponíveis.

## Etapa 4 — Publicar a branch local no GitHub

Agora envie a branch de atualização:

```bash
git push -u origin melhoria-v1
```

O que acontece:

- `origin` indica o repositório remoto do GitHub;
- `melhoria-v1` é a branch local que será enviada;
- `-u` configura o acompanhamento (*upstream*) entre a branch local e `origin/melhoria-v1`.

Na primeira publicação, o GitHub cria a branch remota correspondente. Nos próximos envios, estando na branch `melhoria-v1`, normalmente basta executar:

```bash
git push
```

Confira a configuração:

```bash
git branch -vv
```

A branch deverá aparecer associada a `origin/melhoria-v1`.

> **Importante:** publicar a branch não atualiza a `main`. Até aqui, você apenas enviou a linha de desenvolvimento independente para o GitHub.

## Etapa 5 — Comparar a atualização com a main

Antes de integrar, descubra exatamente o que existe em cada linha.

Veja quantos commits são exclusivos de cada lado:

```bash
git rev-list --left-right --count origin/main...melhoria-v1
```

A saída contém dois números:

- primeiro: commits que existem em `origin/main`, mas não em `melhoria-v1`;
- segundo: commits que existem em `melhoria-v1`, mas não em `origin/main`.

Exemplo:

```text
0       31
```

Isso significa que a `origin/main` não tem commits exclusivos em relação à branch de atualização, enquanto `melhoria-v1` possui 31 commits que ainda não chegaram à principal.

Veja os arquivos modificados:

```bash
git diff --stat origin/main...melhoria-v1
git diff --name-status origin/main...melhoria-v1
```

Para revisar o conteúdo das alterações:

```bash
git diff origin/main...melhoria-v1
```

Essas comparações ajudam a confirmar se você está prestes a integrar o trabalho correto.

### Verificar se o fast-forward é possível

Execute:

```bash
git merge-base --is-ancestor origin/main melhoria-v1
```

Interprete o resultado:

- código de saída `0`: a `origin/main` é ancestral da branch de atualização; o fast-forward é possível;
- código de saída `1`: a `origin/main` não é ancestral da atualização; as linhas divergiram ou têm históricos diferentes;
- outro código: ocorreu um erro que precisa ser investigado.

No terminal Linux, você pode consultar o código de saída imediatamente após o comando:

```bash
echo $?
```

Se o resultado for `0`, a integração pode avançar o ponteiro da `main` até o commit da atualização, sem criar um commit de merge.

**Não force um fast-forward quando a verificação falhar.** Se a `main` recebeu commits novos, primeiro será necessário analisar a divergência e decidir como integrar as linhas. Não use `--force` para contornar essa situação.

## Etapa 6 — Integrar a atualização na main local

Antes de integrar, volte para a branch principal:

```bash
git switch main
```

Atualize a `main` local com o estado remoto:

```bash
git pull --ff-only origin main
```

Faça novamente a verificação de ancestralidade, agora considerando a `main` local:

```bash
git merge-base --is-ancestor main melhoria-v1
echo $?
```

Se o resultado for `0`, faça a integração:

```bash
git merge --ff-only melhoria-v1
```

O parâmetro `--ff-only` determina que o Git só deve concluir a operação se ela puder ser feita por fast-forward. Se não for possível, o comando para sem criar um merge commit.

### O que acontece no fast-forward?

A branch `main` não precisa receber um novo commit de integração. O Git simplesmente move seu ponteiro para o commit mais recente da branch `melhoria-v1`.

Antes:

```text
A---B---C  main
         \
          D---E---F  melhoria-v1
```

Depois:

```text
A---B---C---D---E---F  main
                         ^
                         melhoria-v1
```

O histórico permanece linear e os commits originais são preservados.

## Etapa 7 — Publicar a nova versão da main

Depois da integração local, confira o estado:

```bash
git status
git log --oneline --graph --decorate -15
```

Se estiver tudo correto e a pasta de trabalho estiver limpa, publique a `main`:

```bash
git push origin main
```

Esse comando envia a atualização integrada para o GitHub. A branch principal remota passa a apontar para o novo commit.

> **Atenção:** o `push` publica commits no GitHub. Antes de executá-lo, confira se a branch atual é realmente `main` e se o histórico contém a atualização que você deseja publicar.

## Etapa 8 — Conferir a sincronização final

Execute:

```bash
git fetch origin
git status
git branch -vv
git log --oneline --graph --decorate --all -20
```

No cenário de fast-forward concluído, é esperado que:

- `main` e `origin/main` apontem para o mesmo commit;
- `melhoria-v1` e `origin/melhoria-v1` apontem para o commit da atualização;
- a `main` contenha todos os commits da branch de atualização;
- a pasta de trabalho esteja limpa.

Você também pode comparar diretamente as duas branches principais:

```bash
git rev-list --left-right --count main...origin/main
```

Resultado esperado:

```text
0       0
```

Isso indica que não há commits exclusivos de um lado ou do outro: as referências estão sincronizadas.

## Etapa 9 — O que fazer com a branch de atualização?

Depois da integração, você pode manter a branch como registro do trabalho ou removê-la.

Para manter:

```bash
git branch -vv
```

Para excluir a branch local depois de confirmar que ela foi integrada:

```bash
git branch -d melhoria-v1
```

Para excluir também a branch remota:

```bash
git push origin --delete melhoria-v1
```

A exclusão é opcional. Em projetos pessoais, manter a branch pode ajudar a identificar a linha de desenvolvimento que originou uma versão. Em outros fluxos, é comum removê-la após a integração.

**Não use `git branch -D` como substituto automático de `-d`.** A opção `-D` força a exclusão mesmo quando o Git detecta commits não integrados.

---

## Laboratório — Sua vez

Use um projeto seu que já tenha sido versionado e publicado no GitHub. Não precisa ser um projeto grande: o importante é praticar o ciclo completo.

### Missão

1. Confira o estado do repositório e identifique a branch principal.
2. Crie uma branch local chamada `melhoria-teste` (ou identifique uma branch local de atualização já existente).
3. Faça uma pequena alteração e registre pelo menos um commit, caso esteja simulando o desenvolvimento.
4. Publique a branch com `git push -u origin melhoria-teste`.
5. Atualize as referências com `git fetch origin`.
6. Compare as branches e examine os arquivos alterados.
7. Verifique se o fast-forward é possível.
8. Integre a atualização na `main` usando `git merge --ff-only`, se a verificação permitir.
9. Publique a `main` com `git push origin main`.
10. Confira se o repositório local e o GitHub estão sincronizados.

### Checklist de conclusão

- [ ] A branch de atualização foi criada ou identificada localmente.
- [ ] As alterações foram registradas em commits.
- [ ] A branch local foi publicada com `git push -u`.
- [ ] A comparação com a `main` foi realizada.
- [ ] A possibilidade de fast-forward foi verificada.
- [ ] A integração na `main` foi concluída com segurança.
- [ ] A nova versão foi publicada no GitHub.
- [ ] As referências locais e remotas foram conferidas.

## Problemas que podem aparecer

| Situação | O que significa / como agir |
|---|---|
| `fatal: The current branch has no upstream branch` | A branch ainda não tem rastreamento remoto. No primeiro envio, use `git push -u origin nome-da-branch`. |
| `Everything up-to-date` | Não há commits novos para enviar naquela branch. Confira a branch atual com `git branch`. |
| `non-fast-forward` ao fazer push | O remoto tem commits que sua branch local não contém. Faça `git fetch` e analise a divergência antes de integrar. |
| `Not possible to fast-forward` | As linhas divergiram. Não force a operação: examine os commits e escolha uma estratégia de integração. |
| `working tree not clean` | Existem alterações locais pendentes. Revise-as antes de trocar de branch ou integrar. |
| `src refspec ... does not match any` | O nome da branch informado pode estar incorreto ou a branch/commit pode não existir. Confira com `git branch`. |

## O que você aprendeu

Este fluxo demonstra que uma atualização de projeto não precisa ser feita diretamente na branch principal.

A branch local permite desenvolver e organizar uma nova versão sem alterar imediatamente a linha estável. O primeiro `push -u` publica essa linha no GitHub e estabelece seu rastreamento. A comparação revela a relação entre os históricos. Por fim, o fast-forward integra a atualização quando a principal é ancestral da branch de desenvolvimento, e o `push` publica a nova versão.

**A ideia central:** desenvolver separadamente, revisar antes de integrar, integrar de forma controlada e só então publicar a versão principal.

---

*Git & GitHub: Do zero ao nível profissional · Esron · 2026*
