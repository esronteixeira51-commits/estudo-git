---
title: "Automação e Profissionalismo Avançado"
subtitle: "O salto final — do desenvolvedor que usa Git para o que domina o fluxo completo"
section: "Parte 4"
series: "Git & GitHub — Do zero ao nível profissional"
author: Esron
brand: Esron Tech Books
chapters:
  - "Capítulo 11 — GitHub Actions: CI/CD na Prática"
  - "Capítulo 12 — Segurança, Boas Práticas e Ferramentas Avançadas"
---

# Parte 4 — Automação e Profissionalismo Avançado

> *O salto final — do desenvolvedor que usa Git para o que domina o fluxo completo*

Você já sabe trabalhar sozinho, colaborar em equipe e até consertar bagunças no Git.

Agora vamos dar o salto final: transformar seu trabalho em algo **profissional de verdade**.

O objetivo não é mais só versionar código — é fazer com que o código seja testado, verificado e entregue de forma confiável, sem você precisar lembrar de fazer tudo manualmente.

> **O que você vai aprender nesta parte:**
>
> - Automatizar testes e builds com GitHub Actions
> - Proteger seu repositório com regras, secrets e permissões
> - Usar ferramentas avançadas que as melhores empresas do mundo adotam no dia a dia

Nesta Parte, o seu **cartão de visita** ganha um robô: um workflow que **valida o HTML** a cada Pull Request e outro que **publica o site na internet** sozinho. No fim, você protege a `main` exigindo essa validação, e o seu site fica no ar.

> **📌 Pré-requisitos:** o repositório `treino-git` **público** (Capítulo 3) e as branches de laboratório da Parte 3 já apagadas (seção "Limpeza", no fim da Parte 3).

---

## Capítulo 11 — GitHub Actions: CI/CD na Prática

### 01 — O que é CI/CD?

Imagine que toda vez que você termina uma funcionalidade e faz push, uma máquina automaticamente:

- testa seu código
- verifica se está tudo funcionando
- e se passar nos testes, faz o deploy automaticamente

> **Definição:** CI/CD significa *Continuous Integration* (integração contínua) e *Continuous Deployment* (entrega contínua). Em vez de testar e fazer deploy manualmente, o processo acontece de forma automática e confiável a cada push.

**GitHub Actions** é a ferramenta nativa do GitHub que faz essa automação — gratuita para repositórios públicos e com cota generosa nos privados.

> **🤖 O que o robô fará no cartão de visita:** (1) **validar o HTML**, para que uma página quebrada nunca entre na `main`, e (2) **publicar o site** no GitHub Pages a cada merge. O cartão de visita não tem testes, mas HTML mal fechado é um erro real, e dá para detectá-lo automaticamente.

---

### 02 — Como funciona?

Você cria arquivos YAML dentro da pasta `.github/workflows/`. Cada arquivo é um *workflow* — um conjunto de tarefas que o GitHub executa automaticamente quando algo acontece (push, PR, agendamento, etc.).

```bash
# Criar a estrutura de pastas necessária
mkdir -p .github/workflows
```

---

### 03 — Primeiro workflow: validar o HTML do cartão de visita

O seu primeiro workflow faz uma coisa só: toda vez que alguém abre um Pull Request (ou faz push na `main`), o GitHub baixa o projeto e confere se o HTML está bem formado. Para isso, ele usa o **html-validate**, uma ferramenta de terminal que não precisa de nada instalado no seu projeto.

#### 🧪 Experimente agora: o workflow validar.yml

1. Crie uma branch e a pasta dos workflows:

```bash
git switch main
git pull
git switch -c feature/validar-html
mkdir -p .github/workflows
```

2. No VS Code, crie o arquivo `.github/workflows/validar.yml` com este conteúdo:

```yaml
name: Validar HTML

on:
  pull_request:
  push:
    branches: [main]

permissions:
  contents: read

jobs:
  validar-html:
    runs-on: ubuntu-latest
    steps:
      - name: Baixar o código
        uses: actions/checkout@v7

      - name: Instalar o Node.js
        uses: actions/setup-node@v7
        with:
          node-version: 24

      - name: Validar o HTML
        run: npx --yes html-validate@11 "*.html"
```

3. Faça o commit, envie a branch e abra um Pull Request:

```bash
git add .github/workflows/validar.yml
git commit -m "ci: adiciona a validação do HTML"
git push -u origin feature/validar-html
```

O tipo `ci:` é o do padrão Conventional Commits para mudanças na automação. No GitHub, abra o PR (botão **Compare & pull request**). No fim da página do PR aparece a lista de verificações: uma bolinha amarela enquanto roda e um ✓ verde quando passa, com o nome **Validar HTML / validar-html**. Clique em **Details** (ou abra a aba **Actions**) para ver o log, passo a passo.

**O que significa cada parte:**

| Chave | O que faz |
|---|---|
| `name:` | O nome do workflow, que aparece na aba **Actions** |
| `on:` | Quando ele roda: em todo Pull Request e em todo push na `main` |
| `permissions:` | O que o workflow pode fazer no seu repositório. `contents: read` é o mínimo: só ler |
| `jobs:` | O trabalho a executar. Aqui há um só, chamado `validar-html`, e é esse o nome que você vai exigir no Capítulo 12 |
| `runs-on:` | A máquina virtual onde o job roda (`ubuntu-latest` é um Linux) |
| `steps:` | Os passos, em ordem |
| `uses: actions/checkout@v7` | Usa uma **ação** pronta: baixa o código do seu repositório para a máquina |
| `uses: actions/setup-node@v7` | Outra ação pronta: instala o Node.js, que o html-validate precisa |
| `run: npx ... "*.html"` | Roda um comando de terminal: valida todos os arquivos `.html` da raiz. Se achar um erro, o passo falha e o check fica vermelho |

> **💡 Por que fixar o Node na versão 24?** O html-validate exige uma versão recente do Node. Fixá-la no workflow evita surpresas quando o GitHub mudar a versão que vem de fábrica nas máquinas. Os números depois do `@` (`@v7`) são as versões das ações em novembro de 2026: o Dependabot (Capítulo 12) avisa quando sair uma nova.

4. Agora **quebre o HTML de propósito** e veja o robô reprovar. Na mesma branch, no `index.html`, troque `<h2>Olá, mundo!</h2>` por `<h2>Olá, mundo!<h2>` (falta a barra do fechamento), salve e envie:

```bash
git add index.html
git commit -m "fix: quebra o HTML de propósito"
git push
```

O PR ganha um ✗ vermelho. Clique em **Details** e leia o erro: o html-validate aponta a linha e a regra violada, como `close-order` (elemento que não foi fechado).

5. Conserte: volte o título para `<h2>Olá, mundo!</h2>`, faça um novo commit (`fix: corrige o fechamento do título`) e envie. O check volta a ficar verde.
6. Faça o merge do PR (**Merge pull request**, **Confirm merge** e **Delete branch**) e atualize a sua `main`:

```bash
git switch main
git pull
git branch -d feature/validar-html
```

> **⚠️ Um ✗ vermelho avisa, mas não bloqueia sozinho.** No passo 4, o botão de merge continuou disponível. Para o GitHub **impedir** o merge de um PR com check vermelho, é preciso exigir o check na proteção da `main`: você faz isso no Capítulo 12, seção 01.

---

### 04 — Publicando o cartão de visita no GitHub Pages

O **GitHub Pages** hospeda sites estáticos (HTML e CSS) de graça, direto do seu repositório. Com um segundo workflow, o site é publicado automaticamente a cada merge na `main`.

> **📌 Lembrete:** o Pages gratuito exige repositório **público** (Capítulo 3).

#### 🧪 Experimente agora: colocar o site no ar

1. **Ligue o Pages com GitHub Actions.** No GitHub, abra **Settings → Pages**. Em **Build and deployment**, em **Source**, escolha **GitHub Actions**.
2. Crie a branch e o arquivo do workflow:

```bash
git switch main
git pull
git switch -c feature/publicar-site
```

No VS Code, crie o arquivo `.github/workflows/publicar.yml`:

```yaml
name: Publicar no GitHub Pages

on:
  push:
    branches: [main]

permissions:
  contents: read
  pages: write
  id-token: write

jobs:
  publicar:
    runs-on: ubuntu-latest
    environment:
      name: github-pages
      url: ${{ steps.deployment.outputs.page_url }}
    steps:
      - name: Baixar o código
        uses: actions/checkout@v7

      - name: Configurar o Pages
        uses: actions/configure-pages@v6

      - name: Empacotar o site
        uses: actions/upload-pages-artifact@v5
        with:
          path: '.'

      - name: Publicar
        id: deployment
        uses: actions/deploy-pages@v5
```

3. Faça o commit, envie a branch e abra o Pull Request:

```bash
git add .github/workflows/publicar.yml
git commit -m "ci: publica o site no GitHub Pages"
git push -u origin feature/publicar-site
```

Espere o ✓ verde da validação e faça o merge. O merge gera um push na `main`, e é esse push que dispara o `publicar.yml`.

4. Acompanhe na aba **Actions**: o workflow **Publicar no GitHub Pages** roda e, no fim, mostra o endereço do site, neste formato:

```text
https://SEU-USUARIO.github.io/treino-git/
```

**Resultado:** o seu cartão de visita está **no ar**. Abra o endereço no navegador.

5. Veja o ciclo completo funcionando: abra um PR com uma mudança visível (por exemplo, a frase de apresentação), espere o ✓, faça o merge e atualize a página do site. A mudança aparece sozinha.

**O que significa cada parte:**

| Chave | O que faz |
|---|---|
| `permissions: pages: write` e `id-token: write` | Dão ao workflow o direito de publicar no Pages. O `id-token` é uma credencial temporária, gerada pelo próprio GitHub: **nenhum secret** é necessário |
| `environment: github-pages` | Registra a publicação como um "deploy" do ambiente `github-pages`, e o `url:` mostra o endereço do site |
| `actions/configure-pages` | Prepara o Pages para receber o site |
| `actions/upload-pages-artifact` | Empacota os arquivos. O `path: '.'` empacota a raiz do repositório; arquivos ocultos, como a pasta `.github`, ficam de fora |
| `actions/deploy-pages` | Publica o pacote e devolve o endereço (`page_url`) |

> **⚠️ Se o workflow falhar logo no passo "Configurar o Pages",** o passo 1 não foi feito: a opção **Source** ainda não está em **GitHub Actions**.

> **💡 Tudo o que está na raiz do repositório vai para o site.** O repositório já é público, então nada novo fica exposto, mas lembre-se: o que você publica, o mundo inteiro vê.

---

### 05 — Outros usos comuns de GitHub Actions

- Rodar lint — verificação automática de qualidade e estilo de código
- Buildar o projeto e gerar os artefatos de produção
- Fazer deploy automático para **Vercel, Netlify ou GitHub Pages** a cada merge na `main` (o do GitHub Pages você acabou de fazer)
- Enviar notificações via Slack ou e-mail quando algo falha
- Gerar changelogs e criar releases automáticos

---

## Capítulo 12 — Segurança, Boas Práticas e Ferramentas Avançadas

Chegamos ao nível que as empresas esperam de um desenvolvedor pleno ou sênior. Esta seção reúne as práticas e ferramentas que separam repositórios amadores de repositórios profissionais.

### 01 — Proteção da branch main

No GitHub, você pode configurar regras para blindar a branch principal contra alterações acidentais. Há dois recursos para isso: as **Branch Protection Rules** (regras de proteção de branch, hoje chamadas de "clássicas") e os **Rulesets** (conjuntos de regras), o caminho mais novo e flexível. Nos dois, você pode, por exemplo:

- Exigir Pull Request aprovado por pelo menos um revisor
- Exigir que os testes (status checks) passem antes do merge
- Impedir push direto na `main`
- Exigir histórico linear (sem merge commits diretos)

> **⚠️ Atenção ao dono do repositório:** por padrão, as regras de Pull Request e de status checks **não valem para quem tem permissão de administrador**, que é o seu caso num repositório seu. Você continua conseguindo dar push direto na `main`. Para a regra valer **também para você**, marque **Do not allow bypassing the above settings** (nas Branch Protection Rules) ou não adicione ninguém à **Bypass list** (nos Rulesets). Já o force push e a exclusão da branch ficam bloqueados para todos, administradores incluídos, a menos que você os habilite.

> **Como configurar uma Branch Protection Rule:** vá em **Settings → Branches**. Em "Branch protection rules", clique em **Add classic branch protection rule**. Digite `main` em "Branch name pattern" e marque as opções desejadas.

> **Como configurar um Ruleset:** vá em **Settings → Rules → Rulesets** e clique em **New ruleset → New branch ruleset**. Dê um nome, troque o "Enforcement status" de *Disabled* para **Active** (com *Disabled*, nada é aplicado), escolha a branch padrão como alvo e marque as regras desejadas.

> **📌 Disponibilidade:** as duas opções existem em repositórios **públicos** de contas GitHub Free e em repositórios públicos e **privados** de contas Pro, Team ou Enterprise Cloud. Num repositório **privado** de uma conta gratuita, essas telas não oferecem a proteção. O GitHub também permite converter regras clássicas em Rulesets quando você quiser migrar.

#### 🧪 Experimente agora: exigir a validação para entrar na `main`

Agora o robô deixa de ser um aviso e vira uma regra.

1. Em **Settings → Branches**, clique em **Add classic branch protection rule**, digite `main` em "Branch name pattern" e marque:
   - **Require a pull request before merging**. Deixe **Require approvals** desmarcado: o GitHub não deixa o autor aprovar o próprio PR, e como você é a única pessoa do projeto, exigir aprovação trancaria você para fora.
   - **Require status checks to pass before merging**. No campo de busca, procure `validar-html` e selecione. Ele só aparece na lista porque o workflow já rodou na última semana.
   - **Do not allow bypassing the above settings**, para a regra valer também para você.
2. Clique em **Create**.
3. Prove que a regra funciona tentando o caminho proibido:

```bash
git switch main
git pull
# no README.md, acrescente uma linha qualquer e salve
git add README.md
git commit -m "docs: teste de push direto"
git push
```

O push é **recusado**: a mensagem começa com `remote: error: GH006: Protected branch update failed for refs/heads/main` e explica que a mudança precisa passar por um Pull Request. Descarte o commit de teste com `git reset --hard origin/main`.

4. Agora o caminho certo: crie uma branch, quebre o HTML de propósito (como no Capítulo 11), abra o PR e repare que o botão **Merge pull request** fica **desabilitado** enquanto o check estiver vermelho. Conserte o HTML, espere o ✓ verde e faça o merge.

> **📌 O nome do check:** o GitHub pede o nome do **job** (`validar-html`). Se você renomear o job no workflow, precisa atualizar a regra.

> **⚠️ Quer refazer exercícios que commitam direto na `main`?** Alguns exercícios das Partes anteriores (como o Exercício 10) commitam na `main` de propósito. Com a regra ativa, eles não funcionam. Desative a regra temporariamente (em **Settings → Branches**, botão **Delete** da regra) ou use um repositório de teste.

---

### 02 — Secrets: armazenando informações sensíveis

> **⚠️ Nunca faça isso:** nunca coloque senhas, tokens de API, chaves privadas ou qualquer informação sensível diretamente no código ou no arquivo de workflow. Mesmo em repositórios privados, isso é uma falha de segurança grave.

Use os **Secrets do GitHub** para armazenar informações sensíveis com segurança:

1. Vá em **Settings → Secrets and variables → Actions**.
2. Clique em **New repository secret**.
3. Adicione seus secrets (exemplo: `VERCEL_TOKEN`, `DATABASE_URL`).
4. Use no workflow com a sintaxe `${{ secrets.NOME_DO_SECRET }}`.

Exemplo de uso num workflow:

```yaml
- name: Deploy para Vercel
  run: vercel --token ${{ secrets.VERCEL_TOKEN }}
```

> **💡 E o cartão de visita?** Ele não precisou de nenhum secret: o deploy no GitHub Pages usa o `id-token: write`, uma credencial temporária gerada pelo próprio GitHub. Secrets entram quando o workflow precisa falar com um serviço de fora, como a Vercel ou um banco de dados.

---

### 03 — Ferramentas importantes do GitHub

| Ferramenta | O que faz |
|---|---|
| **Dependabot** | Atualiza dependências automaticamente e alerta sobre vulnerabilidades de segurança |
| **Code Scanning** | Analisa o código em busca de falhas de segurança usando análise estática |
| **GitHub CLI (`gh`)** | Executa quase tudo direto do terminal: criar PRs, issues, releases, etc. |
| **CODEOWNERS** | Define quem deve obrigatoriamente revisar alterações em cada pasta do projeto |

Exemplo de arquivo `.github/CODEOWNERS`:

```
# Todo o repositório — revisado pelo dono
*                   @SEU-USUARIO

# Frontend — revisado pelo time de front (equipes só existem em organizações)
/src/frontend/      @time-frontend

# Backend — revisado pelo time de back
/backend/           @time-backend
```

#### 🧪 Experimente agora: Dependabot e CODEOWNERS no cartão de visita

1. Crie uma branch e dois arquivos dentro da pasta `.github`:

```bash
git switch main
git pull
git switch -c feature/dependabot-codeowners
```

`.github/dependabot.yml`:

```yaml
version: 2
updates:
  - package-ecosystem: "github-actions"
    directory: "/"
    schedule:
      interval: "weekly"
```

`.github/CODEOWNERS` (troque `SEU-USUARIO` pelo seu usuário do GitHub):

```
* @SEU-USUARIO
```

2. Faça o commit, abra o PR, espere o ✓ verde e faça o merge:

```bash
git add .github/dependabot.yml .github/CODEOWNERS
git commit -m "chore: liga o Dependabot e define o dono do repositório"
git push -u origin feature/dependabot-codeowners
```

**O que esperar do Dependabot:** uma vez por semana, ele confere as versões das ações usadas em `.github/workflows` (como `actions/checkout@v7`). Quando existe uma versão mais nova, ele abre **sozinho um Pull Request** propondo a atualização, e o seu check `validar-html` roda nesse PR como em qualquer outro. Você revisa e faz o merge, seguindo o fluxo que já conhece. Se tudo estiver atualizado, nada acontece, e está certo.

**O que esperar do CODEOWNERS:** num repositório só seu, ele não bloqueia nada, porque você é o autor de todos os PRs. Ele mostra o mecanismo: quando **outra pessoa** (por exemplo, por um fork) abre um PR mexendo num arquivo, o GitHub pede automaticamente a revisão do dono. Dá até para tornar essa revisão obrigatória, marcando **Require review from Code Owners** na regra de proteção.

---

### 04 — Boas práticas profissionais

| Prática | Por quê importa |
|---|---|
| **Nunca force push em branches compartilhadas** | Sobrescreve trabalho alheio sem aviso |
| **Commits pequenos e atômicos** | Facilita revisão, rollback e entendimento do histórico |
| **Conventional Commits consistentemente** | Permite geração automática de changelogs e versionamento semântico |
| **Atualizar a branch antes do PR** | Evita conflitos na hora do merge e acelera a revisão |
| **Deletar branches após o merge** | Mantém o repositório organizado e sem branches mortas |
| **Proteger a branch main** | Garante que código não revisado nunca entre em produção |

---

### 05 — Ferramentas avançadas

| Ferramenta | Quando usar |
|---|---|
| **Git LFS** | Arquivos grandes que não devem ficar no repositório principal: imagens, datasets, vídeos, binários |
| **Git Submodules** | Quando um projeto depende de outro repositório Git como dependência versionada |
| **Monorepos** | Gerenciar múltiplos projetos ou serviços dentro de um único repositório centralizado |

> **💡 Quando aprender essas ferramentas?** Git LFS, Submodules e Monorepos são para necessidades específicas — não para todo projeto. Aprenda-as quando encontrar o problema que elas resolvem. Por ora, saber que existem já é suficiente.

---

### ✅ Checkpoint: faça sem consultar

Num terminal novo, sem abrir o livro, tente cada item. Se travar, volte ao trecho indicado.

| # | Desafio | Se travar, revise |
|---|---|---|
| 1 | Escrever, sem copiar, um workflow que rode em todo Pull Request e baixe o código do repositório | Capítulo 11, seção 03 |
| 2 | Provocar uma falha de HTML, achar o erro no log da aba Actions e corrigir | Capítulo 11, seção 03 |
| 3 | Explicar por que um ✗ vermelho, sozinho, não impede o merge | Capítulo 11 (aviso da seção 03) e Capítulo 12, seção 01 |
| 4 | Configurar a proteção da `main` exigindo o check e provar que o push direto é recusado | Capítulo 12, seção 01 |
| 5 | Explicar para que serve o `permissions` de um workflow e por que o deploy do cartão de visita não precisa de nenhum secret | Capítulo 11, seção 04, e Capítulo 12, seção 02 |

---

## 🎓 Exercício final — Sua primeira contribuição real

Você praticou fork e Pull Request num projeto feito para treinar (Exercício 11). Agora vem o desafio de verdade: contribuir com um projeto **real**, com uma pessoa real revisando o seu trabalho. Este é o **Exercício 12**, e o último do livro.

**Situação:** você quer deixar uma contribuição sua num projeto open source que existe de verdade.

**Objetivo:** percorrer o ciclo completo de uma contribuição: escolher uma issue, combinar com o projeto, implementar, abrir o Pull Request e responder à revisão.

**Sua missão:**

1. **Escolha uma issue.** Na barra de busca do GitHub, selecione **Issues** e pesquise `is:issue is:open label:"good first issue" no:assignee`. O rótulo `good first issue` é o que os projetos usam para marcar tarefas boas para quem está começando. Prefira um projeto que você usa ou entende, com atividade recente (commits e Pull Requests mesclados nas últimas semanas) e sem Pull Request já aberto para aquela issue.
2. **Leia as regras do projeto:** o `CONTRIBUTING.md`, o `CODE_OF_CONDUCT.md`, o modelo de Pull Request (se houver) e o padrão das mensagens de commit (veja `git log --oneline` dos commits recentes). Se o projeto tiver uma política sobre contribuições feitas com ajuda de IA, leia e siga.
3. **Combine antes de começar:** comente na issue que você gostaria de trabalhar nela e espere uma resposta.
4. **Prepare o ambiente:** faça o fork, clone o **seu** fork, adicione o projeto original como `upstream` e crie uma branch com um nome descritivo.
5. **Faça uma mudança pequena e focada**, no estilo do projeto, e rode os testes dele, se houver.
6. **Abra o Pull Request** para a branch padrão do projeto, com `Fixes #NÚMERO` na descrição, para ligá-lo à issue.
7. **Responda à revisão** com educação e rapidez. Novos commits na mesma branch atualizam o Pull Request sozinhos.

**✅ Como saber que deu certo:**

- O Pull Request aparece no repositório original, **ligado à issue** (a issue mostra o PR).
- Os checks do projeto rodaram, e você respondeu a todos os comentários da revisão.
- Se o PR for mesclado, a issue fecha sozinha. Se for recusado ou ficar sem resposta por um tempo, **o exercício continua valendo**: você completou o ciclo e recebeu feedback real.

> **💡 Boas maneiras:** trabalhe em **uma issue por vez**. Entenda cada linha que você envia. Nunca copie código sem ter certeza da licença. Seja paciente: a maioria dos mantenedores é voluntária. E lembre-se de que ouvir "não" faz parte do processo.

O passo a passo, um modelo de descrição de Pull Request e como atualizar a sua branch quando o projeto andar estão no **Apêndice D**.

---

## ✅ Fim da Parte 4

**Parabéns.**

Ao terminar esta parte, você domina o fluxo de trabalho com Git e GitHub que equipes profissionais usam no dia a dia.

Você agora sabe:

- Automatizar testes, builds e deploys com GitHub Actions
- Validar o HTML do seu site em cada Pull Request e publicá-lo no GitHub Pages
- Exigir que a validação passe antes de qualquer merge na `main`
- Escrever workflows em YAML e entender cada parte da sintaxe
- Proteger a branch `main` com Branch Protection Rules ou Rulesets
- Armazenar credenciais com segurança usando GitHub Secrets
- Usar Dependabot, Code Scanning, GitHub CLI e CODEOWNERS
- Aplicar as boas práticas que as melhores equipes do mercado usam
- Conhecer ferramentas avançadas como Git LFS, Submodules e Monorepos
- Contribuir com um projeto open source de verdade, de uma issue até um Pull Request

> **🌐 E o seu cartão de visita está no ar**, em `https://SEU-USUARIO.github.io/treino-git/`. Compartilhe o link.

---

*Você não é mais alguém que "sabe usar Git".*

**Você é alguém que sabe trabalhar em equipe com Git e GitHub.**

---

## Próximo passo

Vá para a **Parte 5 — Referência Rápida**, onde você encontra o Cheat Sheet completo, o Dicionário de Comandos e os Exercícios Práticos com Resoluções.
