# Histórico de mudanças

Todas as mudanças relevantes do livro ficam neste arquivo. O formato segue o [Keep a Changelog](https://keepachangelog.com/pt-BR/1.1.0/), e as versões seguem o [Versionamento Semântico](https://semver.org/lang/pt-BR/).

## [1.0.0] — a definir (data da release)

Primeira versão publicada, com o **cartão de visita** como projeto fio-condutor das quatro Partes.

### Adicionado

- **Cartão de visita:** um site de uma página (HTML e CSS puros) que o aluno constrói, versiona e publica ao longo do livro: seções em branches (Parte 2), erros e correções numa branch de laboratório (Parte 3) e validação automática de HTML com deploy no GitHub Pages (Parte 4).
- Blocos **"Experimente agora"** com saídas reais e **checkpoints "faça sem consultar"** no fim de cada Parte.
- **Exercício 12:** a primeira contribuição real, a partir de uma issue `good first issue`.
- **Terminal em 10 minutos** (Parte 0, seção 08), **autenticação no GitHub** (navegador, GitHub CLI, SSH e token), **fetch vs pull** (Capítulo 3, seção 05) e **patches** (Capítulo 9, seção 04).
- Saídas esperadas dos comandos principais, a configuração `pull.rebase` e a explicação do erro `divergent branches`.
- Licença **CC BY-NC-SA 4.0** e este histórico de mudanças.
- Montagem do **PDF e do ePub** (`scripts/montar-livro.sh`) e um workflow que publica a release a cada tag `v*`.

### Alterado

- Os 12 exercícios agora ficam no fim de cada Parte, e o Capítulo 15 virou um índice.
- O capítulo de história foi revisado com fontes (datas de 2005, números do Octoverse, aquisição do GitHub pela Microsoft).
- A proteção da branch `main` cobre os Rulesets, o bypass de administradores e a disponibilidade por plano.
- Os workflows da Parte 4 foram reescritos para rodar no repositório do aluno, com as versões atuais das ações.
- Metadados do cheatsheet atualizados e promessas sem fonte removidas.

### Corrigido

- Exercício 03: o passo que sobrescrevia o `index.html` com `echo` apagava o site.
- Exercício 04: quebrava para quem configurou `init.defaultBranch main` na Parte 0.
- Exercício 06: faltava a preparação (criar o remote errado), e o Exercício 07 esperava uma mensagem que aparece traduzida no Git em português.
- Exercícios 09 e 10: atribuíam o commit de merge ao `git pull` e gravavam em pastas que não existiam.
- Reflog e `reset --hard`: o reflog só recupera commits, nunca mudanças que não foram commitadas.
- Aliases e `settings.json` do apêndice (um alias nunca funcionava e outro era perigoso).
