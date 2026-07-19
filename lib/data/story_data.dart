import '../models/story_bank.dart';

/// Bancos de palavras sorteadas para preencher as lacunas das histórias.
class StoryWordBanks {
  StoryWordBanks._();

  static const personagem = [
    'um pirata desdentado',
    'uma bailarina de patins',
    'um robô apaixonado por sanduíches',
    'uma vovó ninja',
    'um cachorro que fala francês',
    'um mágico desempregado',
    'uma sereia enjoada de água',
    'um super-herói com medo de altura',
    'um alienígena turista',
    'um dinossauro de óculos escuros',
    'uma bruxa que só faz bolo',
    'um cowboy que anda de patinete',
  ];

  static const lugar = [
    'no meio do supermercado',
    'em cima de uma montanha de gelatina',
    'dentro de um elevador quebrado',
    'no fundo do oceano',
    'numa lua feita de queijo',
    'no banheiro de um avião',
    'em um castelo insuflável',
    'no estacionamento de um shopping',
    'em um circo de pulgas',
    'dentro de uma geladeira gigante',
    'no topo da Torre Eiffel',
    'numa ilha cheia de patos',
  ];

  static const objeto = [
    'um guarda-chuva furado',
    'uma colher mágica',
    'um chinelo voador',
    'uma caixa de papelão misteriosa',
    'um controle remoto quebrado',
    'uma escova de dentes gigante',
    'um chapéu que fala',
    'uma mochila sem fundo',
    'um espelho zoado',
    'uma pizza que nunca esfria',
  ];

  static const adjetivo = [
    'extremamente peludo',
    'brilhante como purpurina',
    'completamente de cabeça para baixo',
    'muito envergonhado',
    'gigantesco e fofo',
    'invisível nas terças-feiras',
    'cheio de bolinhas coloridas',
    'assustadoramente educado',
    'pegajoso feito chiclete',
    'com cheiro de biscoito',
  ];

  static const verbo = [
    'dançou break',
    'soltou um espirro gigante',
    'começou a cantar ópera',
    'tropeçou nas próprias pernas',
    'fez uma reverência exagerada',
    'saiu correndo de marcha à ré',
    'fez uma careta assustadora',
    'começou a fazer bolhas de sabão',
    'gritou "abacate!" sem motivo',
    'começou a imitar um robô',
  ];

  static const animal = [
    'um hipopótamo de biquíni',
    'uma galinha de capacete',
    'um coala DJ',
    'um tubarão vegetariano',
    'uma lhama com óculos escuros',
    'um pinguim de terno',
    'um esquilo detetive',
    'uma tartaruga velocista',
    'um camelo surfista',
    'um canguru contador de piadas',
  ];

  static const numero = [
    '3', '7', '12', '42', '100', '5 mil', '2', '99', '8', '15',
  ];

  static const comida = [
    'um brigadeiro gigante',
    'macarrão com purpurina',
    'um pastel voador',
    'sorvete de picles',
    'pipoca que canta',
    'um bolo com sabor de meia',
    'coxinha de dinossauro',
    'suco de melancia com pimenta',
    'pizza de chiclete',
    'um pudim tímido',
  ];

  static const som = [
    'BUUUM',
    'PLIM PLIM',
    'TCHIBUM',
    'CROC CROC',
    'FIU FIU',
    'BZZZZZ',
    'TOING!',
    'SPLASH',
    'HONK HONK',
    'ZAP!',
  ];
}

/// Templates de "história maluca" no estilo mad-libs, com lacunas que
/// serão preenchidas por sorteio dos bancos de palavras acima.
final List<StoryTemplate> storyTemplates = [
  StoryTemplate(
    title: 'O dia mais maluco da viagem',
    parts: 'Era uma vez {personagem} que, {lugar}, encontrou {objeto}. '
        'De repente, ficou {adjetivo} e {verbo}! Um {animal} apareceu do nada '
        'e gritou "{som}" {numero} vezes seguidas. No final, todos comeram '
        '{comida} e riram até o pôr do sol.',
  ),
  StoryTemplate(
    title: 'A aventura inesperada',
    parts: 'Tudo começou quando {personagem} decidiu ir {lugar} carregando '
        '{objeto}. Sem perceber, ficou {adjetivo} e {verbo} bem na frente de '
        '{animal}. O susto foi tão grande que fez "{som}", e a única solução '
        'foi comer {comida} rapidamente, {numero} garfadas por segundo.',
  ),
  StoryTemplate(
    title: 'O mistério da estrada',
    parts: '{personagem} estava {lugar} quando avistou {objeto} brilhando ao '
        'longe. Curioso, ficou {adjetivo} e {verbo} sem parar. Foi então que '
        '{animal} surgiu fazendo "{som}", pedindo educadamente por '
        '{comida} — exatamente {numero} porções, por favor.',
  ),
  StoryTemplate(
    title: 'A festa surpresa',
    parts: 'Ninguém esperava que {personagem} fosse aparecer {lugar} '
        'segurando {objeto}. A plateia ficou {adjetivo}, e alguém {verbo} de '
        'tanta emoção. No meio da festa, {animal} entrou fazendo "{som}" e '
        'trouxe {comida} suficiente para {numero} convidados.',
  ),
  StoryTemplate(
    title: 'O plano genial (que deu errado)',
    parts: 'O plano de {personagem} era simples: ir {lugar}, usar {objeto} e '
        'voltar antes do jantar. Só que tudo ficou {adjetivo} quando '
        '{animal} apareceu e {verbo} bem na hora errada. Resultado: um "{som}" '
        'ecoou por {numero} quilômetros, e a única coisa que sobrou foi '
        '{comida}.',
  ),
  StoryTemplate(
    title: 'A lenda da estrada sem fim',
    parts: 'Contam que {personagem}, {lugar}, guardava {objeto} havia '
        '{numero} anos. Um dia, ficou {adjetivo} e resolveu {verbo} na '
        'frente de {animal}. O barulho "{som}" assustou todo mundo, mas no '
        'fim a paz voltou com um banquete de {comida}.',
  ),
];
