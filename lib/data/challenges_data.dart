import '../models/quick_challenge.dart';

const _listar = ChallengeType.listar;
const _frase = ChallengeType.completarFrase;
const _palavra = ChallengeType.palavraRapida;

/// Banco de Desafios Rápidos — cronometrados, para jogar contra o tempo.
final List<QuickChallenge> quickChallenges = [
  // Listar itens de uma categoria
  QuickChallenge(type: _listar, seconds: 30, prompt: 'Liste 5 animais que começam com a letra B.'),
  QuickChallenge(type: _listar, seconds: 30, prompt: 'Liste 5 frutas.'),
  QuickChallenge(type: _listar, seconds: 30, prompt: 'Liste 5 países da América do Sul.'),
  QuickChallenge(type: _listar, seconds: 30, prompt: 'Liste 5 cores diferentes.'),
  QuickChallenge(type: _listar, seconds: 30, prompt: 'Liste 5 personagens de desenho animado.'),
  QuickChallenge(type: _listar, seconds: 30, prompt: 'Liste 5 marcas de carro.'),
  QuickChallenge(type: _listar, seconds: 30, prompt: 'Liste 5 profissões.'),
  QuickChallenge(type: _listar, seconds: 30, prompt: 'Liste 5 times de futebol.'),
  QuickChallenge(type: _listar, seconds: 30, prompt: 'Liste 5 comidas típicas brasileiras.'),
  QuickChallenge(type: _listar, seconds: 30, prompt: 'Liste 5 super-heróis.'),
  QuickChallenge(type: _listar, seconds: 30, prompt: 'Liste 5 instrumentos musicais.'),
  QuickChallenge(type: _listar, seconds: 30, prompt: 'Liste 5 objetos que existem dentro deste carro agora.'),
  QuickChallenge(type: _listar, seconds: 20, prompt: 'Liste 3 coisas redondas que você consegue ver ou lembrar.'),
  QuickChallenge(type: _listar, seconds: 30, prompt: 'Liste 5 animais de fazenda.'),
  QuickChallenge(type: _listar, seconds: 30, prompt: 'Liste 5 filmes da Disney ou Pixar.'),
  QuickChallenge(type: _listar, seconds: 30, prompt: 'Liste 5 esportes olímpicos.'),
  QuickChallenge(type: _listar, seconds: 30, prompt: 'Liste 5 sobremesas.'),
  QuickChallenge(type: _listar, seconds: 30, prompt: 'Liste 5 nomes de cidades brasileiras.'),
  QuickChallenge(type: _listar, seconds: 20, prompt: 'Liste 3 palavras que rimam com "mar".'),
  QuickChallenge(type: _listar, seconds: 30, prompt: 'Liste 5 animais que vivem no mar.'),
  QuickChallenge(type: _listar, seconds: 30, prompt: 'Liste 5 brinquedos que você tinha quando criança.'),
  QuickChallenge(type: _listar, seconds: 30, prompt: 'Liste 5 coisas que a gente leva para uma viagem de praia.'),
  QuickChallenge(type: _listar, seconds: 30, prompt: 'Liste 5 animais que voam.'),
  QuickChallenge(type: _listar, seconds: 30, prompt: 'Liste 5 doces ou balas.'),

  // Completar frases (respostas livres, o grupo avalia)
  QuickChallenge(type: _frase, seconds: 20, prompt: 'Se eu ganhasse na loteria, a primeira coisa que eu faria seria...'),
  QuickChallenge(type: _frase, seconds: 20, prompt: 'O superpoder que eu mais queria ter é...'),
  QuickChallenge(type: _frase, seconds: 20, prompt: 'Se eu fosse um animal, eu seria... porque...'),
  QuickChallenge(type: _frase, seconds: 20, prompt: 'A comida mais estranha que eu já experimentei foi...'),
  QuickChallenge(type: _frase, seconds: 20, prompt: 'Quando eu era pequeno(a), eu tinha muito medo de...'),
  QuickChallenge(type: _frase, seconds: 20, prompt: 'Se essa viagem fosse um filme, o título seria...'),
  QuickChallenge(type: _frase, seconds: 20, prompt: 'A viagem dos sonhos que eu queria fazer é para...'),
  QuickChallenge(type: _frase, seconds: 20, prompt: 'Se eu pudesse ter um animal de estimação exótico, seria um...'),
  QuickChallenge(type: _frase, seconds: 20, prompt: 'A coisa mais engraçada que já aconteceu numa viagem em família foi...'),
  QuickChallenge(type: _frase, seconds: 20, prompt: 'Se eu inventasse uma nova cor, o nome dela seria...'),
  QuickChallenge(type: _frase, seconds: 20, prompt: 'Meu prato favorito do mundo todo é...'),
  QuickChallenge(type: _frase, seconds: 20, prompt: 'Quando eu crescer (ou se eu pudesse mudar de profissão), eu quero ser...'),
  QuickChallenge(type: _frase, seconds: 20, prompt: 'Se essa família fosse uma equipe de super-heróis, meu poder seria...'),
  QuickChallenge(type: _frase, seconds: 20, prompt: 'O lugar mais engraçado onde eu já cochilei foi...'),
  QuickChallenge(type: _frase, seconds: 20, prompt: 'Se um alienígena pousasse aqui agora, a primeira coisa que eu diria seria...'),

  // Palavra rápida (associação de tema, respondida na hora)
  QuickChallenge(type: _palavra, seconds: 15, prompt: 'Diga rápido uma palavra do tema: PRAIA.'),
  QuickChallenge(type: _palavra, seconds: 15, prompt: 'Diga rápido uma palavra do tema: NATAL.'),
  QuickChallenge(type: _palavra, seconds: 15, prompt: 'Diga rápido uma palavra do tema: ESCOLA.'),
  QuickChallenge(type: _palavra, seconds: 15, prompt: 'Diga rápido uma palavra do tema: FUTEBOL.'),
  QuickChallenge(type: _palavra, seconds: 15, prompt: 'Diga rápido uma palavra do tema: FAZENDA.'),
  QuickChallenge(type: _palavra, seconds: 15, prompt: 'Diga rápido uma palavra do tema: ESPAÇO.'),
  QuickChallenge(type: _palavra, seconds: 15, prompt: 'Diga rápido uma palavra do tema: FESTA JUNINA.'),
  QuickChallenge(type: _palavra, seconds: 15, prompt: 'Diga rápido uma palavra do tema: SUPER-HERÓIS.'),
  QuickChallenge(type: _palavra, seconds: 15, prompt: 'Diga rápido uma palavra do tema: COZINHA.'),
  QuickChallenge(type: _palavra, seconds: 15, prompt: 'Diga rápido uma palavra do tema: FLORESTA.'),
  QuickChallenge(type: _palavra, seconds: 15, prompt: 'Diga rápido uma palavra do tema: CIRCO.'),
  QuickChallenge(type: _palavra, seconds: 15, prompt: 'Diga rápido uma palavra do tema: INVERNO.'),
  QuickChallenge(type: _palavra, seconds: 15, prompt: 'Diga rápido uma palavra do tema: HOSPITAL.'),
  QuickChallenge(type: _palavra, seconds: 15, prompt: 'Diga rápido uma palavra do tema: FAZENDINHA DE ANIMAIS.'),
  QuickChallenge(type: _palavra, seconds: 15, prompt: 'Diga rápido uma palavra do tema: PARQUE DE DIVERSÕES.'),
];
