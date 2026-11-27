---
title: "A História do Git e do GitHub"
subtitle: "De onde vieram as ferramentas que mudaram o desenvolvimento de software"
series: "Git & GitHub — Do zero ao nível profissional"
author: Esron
brand: Esron Tech Books
location: "Gurupi, Tocantins"
year: 2026
type: "Capítulo Especial • Contexto Histórico"
---

# A História do Git e do GitHub

> *De onde vieram as ferramentas que mudaram o desenvolvimento de software.*

Antes de mergulhar nos comandos e nas práticas, vale entender de onde vieram essas ferramentas. A história do Git e do GitHub não é apenas técnica — é uma história de conflito, colaboração, visão e impacto mundial.

---

## Parte I — A Origem do Git

Para entender o Git, precisamos voltar a 2005 — e a uma das mentes mais influentes da história da computação.

### 1.1 Linus Torvalds e o Linux

Em 1991, um estudante finlandês de 21 anos chamado **Linus Torvalds** publicou no grupo de discussão `comp.os.minix`, da Usenet, uma mensagem que mudaria o mundo da tecnologia:

> *"Estou fazendo um sistema operacional (livre), apenas um hobby, não será grande e profissional como o GNU."*
>
> — Linus Torvalds, 25 de agosto de 1991

Esse sistema operacional era o **Linux**. Em poucos anos, milhares de desenvolvedores ao redor do mundo começaram a contribuir com o projeto. O problema: como coordenar o trabalho de tantas pessoas modificando o mesmo código ao mesmo tempo?

### 1.2 O problema de versionar o Linux

Por anos, o Linux usou um sistema proprietário chamado **BitKeeper** — cedido gratuitamente pela empresa ao projeto. Funcionava bem, mas havia um problema fundamental: software fechado, incompatível com a filosofia open source do Linux.

Em abril de 2005, a relação azedou. Andrew Tridgell, desenvolvedor do Samba, criou uma ferramenta que conversava com os repositórios do BitKeeper, o que Larry McVoy, da BitMover, considerou engenharia reversa do protocolo. A BitMover retirou a licença gratuita, e o projeto do kernel ficou sem o seu sistema de controle de versão. (A disputa é contestada até hoje.)

O mercado de ferramentas da época era dominado por soluções lentas, centralizadas e proprietárias como **CVS** e **Subversion (SVN)**. Nenhuma delas atendia às necessidades de um projeto do porte do Linux — distribuído, com milhares de colaboradores simultâneos.

### 1.3 Linus cria o Git em 10 dias

A resposta de Linus foi típica dele: ao invés de adotar outra solução existente, ele decidiu criar a própria. Em 3 de abril de 2005, Torvalds começou a escrever um novo sistema de controle de versão.

**Os objetivos eram claros desde o início:**

- **Velocidade** — rápido o suficiente para o kernel do Linux
- **Design simples** — fácil de entender por baixo dos panos
- **Suporte a desenvolvimento não-linear** — milhares de branches paralelas
- **Completamente distribuído** — sem servidor central obrigatório
- **Eficiência em projetos grandes** — capaz de lidar com repositórios massivos

> **Resultado:** o primeiro commit do Git é de **7 de abril de 2005**, e o programa já gerenciava o próprio código nesse dia. Segundo o próprio Linus, bastaram cerca de 10 dias para o Git ficar usável no desenvolvimento do kernel (o processo todo, nas palavras dele, começou entre novembro e dezembro de 2004). O primeiro commit do kernel no Git é de **16 de abril**, e em **29 de abril** um teste mediu 6,7 patches por segundo aplicados à árvore do kernel. Era o começo de uma revolução silenciosa.

> *"Eu sou um ser egoísta e nomeio todos os meus projetos com meu próprio nome. Primeiro Linux, agora Git."*
>
> — Linus Torvalds, abril de 2005

O nome **"Git"** é uma gíria britânica que significa algo como "pessoa desagradável". Linus brincou, na época, que dava o próprio nome a todos os projetos. O README do código-fonte do Git diz que o nome pode significar o que você quiser: *"Global Information Tracker"* quando está de bom humor, e algo bem menos educado quando o programa quebra.

---

## Parte II — A Ascensão e Adoção do Git

O Git foi criado para resolver um problema específico do kernel do Linux. Ninguém imaginava que em menos de 20 anos se tornaria a ferramenta de controle de versão dominante no mundo inteiro.

### 2.1 Timeline: do kernel do Linux ao mundo

| Ano  | Marco |
|------|-------|
| **2005** | Linus Torvalds começa o Git em 3 de abril. O primeiro commit é de 7 de abril, e o kernel do Linux passa a usá-lo em meados do mês. Em julho, Junio Hamano assume a manutenção e continua à frente do projeto. |
| **2007** | Em outubro, Chris Wanstrath e Tom Preston-Werner começam a escrever o GitHub (o primeiro commit é de 19 de outubro). |
| **2008** | O **GitHub** é lançado ao público em 10 de abril, por Tom Preston-Werner, Chris Wanstrath e PJ Hyett. A plataforma resolve o maior problema do Git: a colaboração social entre desenvolvedores. Projetos como o Ruby on Rails adotam o Git. |
| **2009** | Em julho, o GitHub passa de 100 mil usuários e hospeda cerca de 135 mil repositórios (90 mil deles públicos). |
| **2010** | O GitHub chega a 1 milhão de repositórios (25 de julho). |
| **2011** | O GitHub chega a 2 milhões de repositórios e, segundo o ReadWriteWeb, passa o SourceForge e o Google Code em número de commits (de janeiro a maio). |
| **2013** | O GitHub chega a 10 milhões de repositórios (23 de dezembro). |
| **2018** | **A Microsoft anuncia a compra do GitHub por US$ 7,5 bilhões em ações** (4 de junho). A comunidade reage com desconfiança, e o GitLab relata mais de 100 mil projetos importados nos dias seguintes. |
| **2019** | O GitHub Actions, com CI/CD embutido, fica disponível para todos (novembro). |
| **2020** | O GitHub chega a cerca de 50 milhões de desenvolvedores e, em 14 de abril, torna gratuitos os recursos básicos, inclusive repositórios privados com colaboradores ilimitados. |
| **2021** | O GitHub Copilot, assistente de programação com IA, entra em prévia técnica (29 de junho). |
| **2022** | O Copilot fica disponível para todos os desenvolvedores (21 de junho), e o Codespaces, ambiente de desenvolvimento na nuvem, para todos os usuários (novembro). |
| **2025** | O CEO Thomas Dohmke anuncia a saída (agosto), e o GitHub passa a integrar a divisão CoreAI da Microsoft. O Octoverse 2025 reporta mais de 180 milhões de desenvolvedores e 630 milhões de repositórios. |
| **2026** | O Octoverse 2026 reporta mais de 225 milhões de desenvolvedores. |

### 2.2 Por que o Git venceu?

Outros sistemas existiam antes — CVS, SVN, Mercurial. O que fez o Git se tornar o padrão universal?

**Distribuído por natureza**
Cada desenvolvedor tem uma cópia completa do repositório. Não há ponto central de falha. Você pode trabalhar offline e sincronizar quando quiser.

**Branches baratas**
No SVN, criar uma branch era uma operação custosa e lenta. No Git, criar uma branch é quase instantâneo — o que mudou completamente a forma de trabalhar.

**Integridade garantida**
Cada commit tem um hash SHA-1 único que garante que o histórico não foi alterado. É impossível mudar um commit sem que o Git perceba.

**Open source e gratuito**
O Git é software livre. Qualquer empresa pode usá-lo, modificá-lo e distribuí-lo sem pagar licença — o que acelerou sua adoção massiva.

---

## Parte III — A História do GitHub

O Git resolveu o problema técnico do controle de versão. Mas faltava uma camada social — um lugar onde desenvolvedores pudessem descobrir, compartilhar e colaborar em código de forma simples.

### 3.1 O nascimento do GitHub

Em outubro de 2007, **Tom Preston-Werner** e **Chris Wanstrath** se conheceram em San Francisco, num bar, depois de um encontro da comunidade Ruby. Os dois eram frustrados com a dificuldade de colaborar em projetos open source — forks manuais, patches enviados por e-mail, listas de discussão caóticas.

A ideia era simples: criar uma plataforma que tornasse o Git **social**. Um lugar onde você pudesse ver o código dos outros, copiar projetos (fork), sugerir mudanças (pull request) e acompanhar o que acontecia nos projetos que você usava.

> O primeiro commit do GitHub é de **19 de outubro de 2007**, feito por Chris. Durante cerca de três meses, os dois trabalharam **à noite e nos fins de semana**, enquanto ainda tinham outros empregos (Tom na Powerset, Chris na CNET). A versão beta privada abriu em janeiro de 2008, PJ Hyett entrou em fevereiro e o site foi lançado ao público em **10 de abril de 2008** — apenas 3 anos após o nascimento do Git.

### 3.2 O conceito que mudou tudo: o Pull Request

A maior inovação do GitHub não foi técnica — foi social. O conceito de **Pull Request** transformou a forma como o mundo colabora em software.

**Antes do GitHub**, contribuir com um projeto open source era assim:

1. Baixar o código-fonte
2. Fazer suas modificações localmente
3. Gerar um arquivo de patch (diff)
4. Enviar o patch por e-mail para a lista de discussão do projeto
5. Esperar dias ou semanas por uma resposta

> **💡 Você vai fazer isso na prática:** gerar e aplicar patches é o assunto do Capítulo 9, seção 04.

**Com o GitHub**, o processo virou:

1. Fazer fork do repositório com um clique
2. Fazer suas modificações na sua cópia
3. Abrir um Pull Request com uma descrição
4. Discussão, revisão e merge acontecem na própria plataforma

> **Impacto real:** Rails, Bootstrap, React, Python, Kubernetes e muitos outros grandes projetos são desenvolvidos no GitHub, usando exatamente esse fluxo. Nem todos: o kernel do Linux, onde tudo começou, continua recebendo contribuições por e-mail (veja os patches no Capítulo 9, seção 04).

### 3.3 A aquisição pela Microsoft

Em junho de 2018, a Microsoft anunciou a compra do GitHub por **US$ 7,5 bilhões** em ações — a terceira maior aquisição da história da empresa, atrás do LinkedIn (US$ 26,2 bilhões, em 2016) e do Skype (US$ 8,5 bilhões, em 2011). A notícia gerou reação imediata na comunidade tech.

Desenvolvedores temiam que a Microsoft, historicamente hostil ao open source, fechasse o GitHub ou o transformasse numa plataforma paga. O GitLab informou ter importado mais de **100 mil projetos** nos dias seguintes ao anúncio.

> **E depois?** A Microsoft, sob a liderança de **Satya Nadella**, havia mudado sua postura em relação ao open source, contribuindo com o Linux e publicando o código do VS Code. Por alguns anos, o GitHub operou com bastante autonomia. Em agosto de 2025, porém, o CEO Thomas Dohmke anunciou a saída, a Microsoft não nomeou um substituto e o GitHub passou a fazer parte da sua divisão **CoreAI**. A plataforma segue crescendo, mas a discussão sobre a sua independência continua aberta.

---

## Parte IV — Git vs GitHub: Diferenças e Impacto Atual

Uma confusão extremamente comum entre iniciantes é tratar Git e GitHub como sinônimos. São ferramentas completamente diferentes — **uma não depende da outra para existir**.

### 4.1 Comparação completa

| Critério | Git | GitHub |
|---|---|---|
| **O que é** | Software instalado no seu computador | Plataforma web na nuvem |
| **Criador** | Linus Torvalds (2005) | Preston-Werner, Wanstrath, Hyett (2008) |
| **Função** | Controle de versão local | Hospedagem e colaboração remota |
| **Funciona sem o outro?** | ✅ Sim — 100% offline | ❌ Não — depende do Git |
| **Custo** | Gratuito e open source | Gratuito (planos pagos para times) |
| **Analogia** | O caderno de anotações | A estante onde você guarda e compartilha o caderno |

> **Alternativas ao GitHub** que também usam o Git por baixo: **GitLab** (muito usado em empresas com servidores próprios), **Bitbucket** (popular com equipes que usam Jira) e **Gitea** (solução leve e self-hosted). Mas o GitHub continua sendo o padrão da indústria.

### 4.2 O impacto do Git no mundo

É difícil exagerar o quanto o Git mudou o desenvolvimento de software. Alguns números para contextualizar:

- **+630 milhões** de repositórios no GitHub (Octoverse 2025)
- **+225 milhões** de desenvolvedores no GitHub (Octoverse 2026)
- **Quase 95%** dos desenvolvedores usam o Git como controle de versão principal (Stack Overflow, 2022)
- O kernel do Linux tem mais de **1 milhão de commits** no Git
- React, Python, Kubernetes, VS Code e Node.js são desenvolvidos no GitHub

> O objetivo original do GitHub, resumido pela própria empresa ao anunciar a venda para a Microsoft em 2018: usar o Git, deixar qualquer pessoa do mundo participar e não cobrar nada de projetos open source.

---

De uma mensagem num grupo de discussão da Usenet em 1991 até uma plataforma com mais de 225 milhões de desenvolvedores em 2026 — essa é a história das ferramentas que você está aprendendo a usar.

Quando você faz um commit ou abre um Pull Request, você participa de uma das maiores colaborações da história humana.

---

## Fontes

Datas e números deste capítulo foram conferidos nas fontes abaixo (consultadas em outubro de 2026). Números do GitHub mudam rápido: ao reutilizar, confira a edição mais recente do Octoverse.

- Git: história e datas de abril de 2005 — Wikipedia, "Git" (en.wikipedia.org/wiki/Git); GitHub Blog, "Git turns 20: A Q&A with Linus Torvalds" (github.blog/open-source/git/git-turns-20-a-qa-with-linus-torvalds)
- Mensagem de Linus em 1991 — Wikipedia, "Linux kernel" (en.wikipedia.org/wiki/Linux_kernel)
- Origem do GitHub — CNBC, "Chris Wanstrath co-founded GitHub" (cnbc.com/2018/06/04/chris-wanstrath-co-founded-github-which-microsoft-bought-for-billions.html)
- Marcos de repositórios e usuários — Wikipedia, "GitHub" (en.wikipedia.org/wiki/GitHub)
- Compra pela Microsoft — GeekWire, "How Microsoft's GitHub acquisition ranks" (geekwire.com/2018/heres-microsofts-github-acquisition-ranks-among-tech-giants-largest-deals); Reuters, "GitLab gains developers after Microsoft buys rival GitHub"; GitHub Blog, "A bright future for GitHub" (github.blog/2018-06-04-github-microsoft)
- Copilot, Actions e Codespaces — Wikipedia, "GitHub Copilot"; GitHub Blog (github.blog)
- GitHub na Microsoft CoreAI (2025) — GeekWire (geekwire.com/2025/github-will-join-microsofts-coreai-group-with-departure-of-ceo-thomas-dohmke)
- Números atuais — GitHub Octoverse 2025 (github.blog/news-insights/octoverse/octoverse-a-new-developer-joins-github-every-second-as-ai-leads-typescript-to-1) e Octoverse 2026 (github.blog/news-insights/octoverse/octoverse-commits-pushes-reach-new-highs-in-2026-as-developers-build-with-agents)
