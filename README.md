# viagemLegal 🚗

App de jogos em família para viagens de carro longas — **100% offline**, sem
depender de internet ou sinal de celular em nenhum momento.

Feito em Flutter, com banco de dados local (Hive), para transformar horas de
estrada em diversão para toda a família: trivia, adivinhações, desafios
contra o tempo e histórias malucas geradas na hora.

## Funcionalidades

- **Cadastro de jogadores** — nome, cor e avatar por pessoa, com pontuação
  individual que persiste mesmo fechando o app.
- **Cronômetro da viagem** — contagem regressiva editável (Ida/Volta),
  com iniciar, pausar e reiniciar a qualquer momento.
- **4 mini-jogos**, todos com rotação de turnos entre os jogadores:
  - **Trivia Familiar** — 800 perguntas de múltipla escolha em 16 categorias
    (Cinema, Música, Esportes, Geografia, História, Ciências, Desenhos,
    Livros, Tecnologia, Brasil, Corpo Humano, Natureza, Matemática, Famosos,
    Curiosidades e Bíblia), em 3 níveis de dificuldade. Nunca repete uma
    pergunta na mesma viagem até o banco inteiro se esgotar. Mostra na hora
    se o jogador acertou ou errou e revela a resposta certa.
  - **Adivinhações (Quem sou eu?)** — 39 personagens/objetos/lugares com
    dicas progressivas; o jogador digita a resposta (sem diferenciar
    acento ou maiúscula/minúscula) e o app confere automaticamente.
  - **Desafios Rápidos** — 54 desafios cronometrados (listar itens,
    completar frases, palavra rápida).
  - **Histórias Malucas** — gerador de histórias estilo "mad-libs" a partir
    de 6 modelos e bancos de palavras, sorteadas na hora.
- **Ranking da viagem** — cards ordenados por pontuação (sem tamanhos fixos,
  então empates não distorcem o layout), com destaque para o líder.
- **Conquistas** — 8 medalhas com metas específicas por jogo, mostrando o
  nome de quem desbloqueou cada uma.
- **Narrador por texto-para-fala** — lê perguntas, dicas e histórias em voz
  alta (motor de TTS nativo do sistema, também offline).
- **Modo escuro** e **modo motorista** (interação mínima, texto maior).
- **Limpar viagem** — apaga jogadores, ranking, cronômetro e progresso das
  perguntas com um toque (com confirmação), mantendo o banco de conteúdo
  intacto.

## Como rodar

Pré-requisitos: [Flutter SDK](https://docs.flutter.dev/get-started/install)
instalado (`flutter doctor` sem erros).

```bash
flutter pub get
flutter run
```

Funciona em Android, iOS, Windows e Web — todas as plataformas configuradas
no projeto. Para gerar um instalável:

```bash
flutter build apk      # Android
flutter build windows   # Windows
```

Nenhuma configuração de API, chave ou variável de ambiente é necessária —
todo o conteúdo (perguntas, dicas, desafios) está embutido no app.

## Stack técnica

- **Flutter / Dart**
- **Hive** — armazenamento local (jogadores, pontuação, progresso da
  viagem), sem nenhuma chamada de rede.
- **Provider** — gerenciamento de estado.
- **flutter_tts** — narração por voz usando o motor nativo do sistema.

## Estrutura do projeto

```
lib/
  data/       # bancos de conteúdo (perguntas, dicas, desafios, histórias)
  models/     # modelos de dados (Player, TriviaQuestion, Achievement...)
  screens/    # telas do app
  services/   # Hive, TTS, progresso de perguntas vistas
  state/      # providers (jogadores, cronômetro, configurações)
  theme/      # cores, tipografia, tokens de design
  widgets/    # componentes reutilizáveis
Instrucoes/   # protótipos de design originais (referência visual)
```

## Testes

```bash
flutter analyze
flutter test
```
