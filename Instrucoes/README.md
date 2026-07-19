# Handoff: viagemLegal — Telas principais

## Overview
App de jogos em família para viagens de carro longas (offline). Este pacote cobre as 5 telas principais do fluxo: Início, Cadastro de jogadores, Menu de jogos, Jogo (Trivia) em andamento, e Ranking & Conquistas.

## Sobre os arquivos de design
Os arquivos deste pacote são **referências de design em HTML** — protótipos mostrando aparência e comportamento pretendidos, não código de produção para copiar diretamente. A tarefa é **recriar estes designs no ambiente de destino do app** — **Flutter/Dart**, usando widgets nativos (Material/Cupertino customizados), não WebView nem HTML embutido.

## Fidelidade
**Alta fidelidade (hifi)**: cores, tipografia, espaçamento e hierarquia finais. Recrie pixel-a-pixel usando widgets Flutter equivalentes.

## Telas

### 1. Início (Home)
- Topo: banner de "estrada" (230px alto) — gradiente de céu (`#ffd98a` → `#ffb877` → `#ff7a45`), sol (círculo `#ffe27a` com glow), faixa de "asfalto" na base (`#3a4a44`), linha tracejada branca simulando pista, silhueta simples de carro.
- Logo "viagemLegal" — Baloo 2, 800, 34px, `#2b2016`.
- Subtítulo "Sua viagem começa aqui" — Nunito 400, 16px, `#8a7c68`.
- Avatares sobrepostos dos jogadores cadastrados (círculos 44px, cores por jogador, borda 3px cor de fundo).
- Botão primário pill "Começar viagem" — fundo `#ff7a45`, texto branco, Baloo 2 700 19px, padding vertical 18px, raio 999px, sombra laranja.
- Link secundário "Cadastrar jogadores" sublinhado.
- Rodapé: "100% offline · sem internet necessária", 13px `#a89a86`.

### 2. Cadastro de jogadores
- Header: "Quem vai jogar?" (Baloo 2 800 28px) + subtítulo.
- Lista de cards de jogador: avatar circular com inicial + nome (700 17px) + pontuação atual (13px `#a89a86`) + botão de editar. Fundo do card `#fffefb`, raio 18px, sombra leve.
- Bloco "Adicionar jogador": borda tracejada `#d8cbb5`, campo de nome, seletor de cor (4 swatches circulares 26px), botão "+ Adicionar" (fundo `#2b2016`, texto creme, pill).
- Botão fixo no rodapé "Continuar" (mesmo estilo do botão primário).

### 3. Menu de jogos
- Header "Escolha um jogo" + contexto ("6h de ida ainda pela frente") + botão de configurações (círculo).
- Grid 2x2 de cards de jogo (raio 22px, min-height 150px, ícone geométrico simples no topo, título Baloo 2 700 18px, subtítulo 12.5px):
  - Trivia Familiar — `#ff7a45` — "100 perguntas"
  - Adivinhações — `#2f7a5f` — "Quem sou eu?"
  - Desafios Rápidos — `#ffc94a` (texto escuro `#2b2016`) — "Contra o tempo"
  - Histórias Malucas — `#8a5a9e` — "Sorteio maluco"
- Link "Ver ranking da viagem →" no rodapé.

### 4. Jogo — Trivia em andamento
- Fundo escuro `#2b2016` (tela de "modo jogo").
- Header: avatar do jogador da vez + "Vez de **Ana**"; botão de narrador (ícone play, texto-para-fala) à direita.
- Barra de progresso: 10 segmentos (4 preenchidos laranja `#ff7a45`, 6 vazios `#5a4a3a`) + texto "Pergunta 4 de 10 · Cinema".
- Card da pergunta: fundo `#3a2e22`, raio 24px, texto Baloo 2 600 22px cor `#fff8ec`.
- 4 botões de resposta empilhados (raio 16px, 16px/18px padding); opção correta/selecionada em destaque `#ff7a45` com sombra, demais em `#4a3a2a`.
- Rodapé: avatares sobrepostos dos jogadores + pontuação inline.

### 5. Ranking & Conquistas
- Header "Ranking da viagem" + subtítulo ("Ida — 6 horas de estrada").
- Pódio top 3: barras de altura proporcional à posição (1º mais alto, cor `#ff7a45`; 2º `#2f7a5f`; 3º `#ffc94a`), avatar acima de cada barra, posição + pontos dentro da barra.
- Seção "Conquistas": grid 4 colunas de medalhas circulares (56px) — desbloqueadas coloridas com sombra, bloqueadas em `#e8ddc9` com legenda cinza-clara.
- Lista dos demais jogadores (posição, avatar, nome, pontos) em cards `#fffefb`.

## Interações & comportamento
- Cadastro: adicionar jogador cria registro persistente local (nome + cor); pontuação por jogador soma entre sessões, mesmo fechando o app.
- Menu de jogos → seleciona um mini-jogo → inicia sessão de jogo com jogadores cadastrados em rotação de turnos.
- Tela de jogo: ao responder, o botão selecionado assume o destaque laranja; barra de progresso avança um segmento por pergunta; ícone de narrador dispara texto-para-fala da pergunta.
- Ranking: recalculado a cada resposta/pontuação; conquistas desbloqueiam por marcos (ex.: X acertos seguidos, jogo completo).
- Todas as telas devem funcionar 100% offline — nenhuma chamada de rede.

## Gerenciamento de estado / dados
- Perfis de jogador: id, nome, cor, pontuação total (persistente — SQLite ou Hive).
- Banco de perguntas/desafios: centenas de itens por categoria e dificuldade (Trivia, Adivinhações, Desafios Rápidos, Histórias Malucas), carregado localmente (sem rede).
- Sessão de jogo em andamento: jogo atual, índice da pergunta, jogador da vez, respostas dadas.
- Conquistas: lista de badges com critério de desbloqueio e estado (bloqueada/desbloqueada) por jogador ou família.

## Design tokens

**Cores**
- Fundo creme: `#fff8ec`
- Texto principal: `#2b2016`
- Texto secundário: `#8a7c68` / `#a89a86`
- Cartão claro: `#fffefb`
- Laranja (primária): `#ff7a45`
- Verde (secundária): `#2f7a5f`
- Amarelo (destaque): `#ffc94a`
- Roxo (4º jogo / noturno): `#8a5a9e`
- Fundo modo jogo (escuro): `#2b2016`, superfícies `#3a2e22` / `#4a3a2a`

**Tipografia**
- Títulos/branding: Baloo 2 (500/600/700/800)
- Corpo/texto: Nunito (400/600/700/800)

**Raios & sombras**
- Botões pill: 999px
- Cards: 16–24px
- Sombras suaves: `0 2px 8px rgba(43,32,22,0.06)` (cards), `0 8px 20px rgba(cor,0.3)` (botões coloridos)

## Assets
Nenhuma imagem externa — toda a ilustração (estrada, sol, ícones de jogo) é feita com formas/gradientes CSS simples. Ícones dos jogos e medalhas são placeholders geométricos (círculo/losango/barra) a substituir por ilustrações finais se desejado.

## Arquivos
- `ViagemLegal.dc.html` — protótipo HTML com as 5 telas lado a lado (referência visual e de conteúdo).
