import '../models/guessing_item.dart';

const _pessoa = GuessingCategory.pessoa;
const _animal = GuessingCategory.animal;
const _objeto = GuessingCategory.objeto;
const _personagem = GuessingCategory.personagem;
const _profissao = GuessingCategory.profissao;
const _lugar = GuessingCategory.lugar;

/// Banco do jogo "Quem sou eu?" — dicas em ordem da mais vaga para a
/// mais óbvia, para dar chance a quem acerta rápido de pontuar mais.
final List<GuessingItem> guessingItems = [
  GuessingItem(category: _animal, answer: 'Elefante', clues: const [
    'Sou o maior animal terrestre do mundo.',
    'Tenho uma tromba enorme que uso como mão.',
    'Minhas orelhas são gigantes, principalmente na África.',
    'Nunca esqueço de nada, dizem por aí.',
  ]),
  GuessingItem(category: _animal, answer: 'Girafa', clues: const [
    'Meu pescoço é o mais comprido do reino animal.',
    'Vivo nas savanas da África.',
    'Como folhas bem no topo das árvores.',
    'Minha pele tem manchas em formato de mosaico.',
  ]),
  GuessingItem(category: _animal, answer: 'Pinguim', clues: const [
    'Sou uma ave, mas não consigo voar.',
    'Vivo em lugares muito gelados.',
    'Ando meio desajeitado, rebolando de um lado para o outro.',
    'Uso minhas asas como nadadeiras na água.',
  ]),
  GuessingItem(category: _animal, answer: 'Camaleão', clues: const [
    'Consigo mudar de cor.',
    'Meus olhos se movem de forma independente um do outro.',
    'Tenho uma língua bem comprida e pegajosa.',
    'Sou um tipo de lagarto conhecido pela camuflagem.',
  ]),
  GuessingItem(category: _animal, answer: 'Coala', clues: const [
    'Durmo cerca de 20 horas por dia.',
    'Vivo agarrado em árvores na Austrália.',
    'Como quase só folhas de eucalipto.',
    'Muita gente me confunde com um urso, mas sou marsupial.',
  ]),
  GuessingItem(category: _animal, answer: 'Tubarão', clues: const [
    'Vivo nos oceanos e sou um predador temido.',
    'Tenho várias fileiras de dentes afiados.',
    'Preciso nadar sem parar para respirar, em algumas espécies.',
    'Fiquei famoso em um filme chamado "Tubarão".',
  ]),
  GuessingItem(category: _animal, answer: 'Polvo', clues: const [
    'Tenho oito braços cheios de ventosas.',
    'Consigo mudar de cor e textura para me camuflar.',
    'Meu sangue é azul.',
    'Sou um dos animais mais inteligentes do oceano.',
  ]),
  GuessingItem(category: _animal, answer: 'Canguru', clues: const [
    'Sou de origem australiana.',
    'Carrego meus filhotes numa bolsa na barriga.',
    'Me movimento dando pulos com minhas patas traseiras fortes.',
    'Também uso a cauda para me equilibrar.',
  ]),
  GuessingItem(category: _animal, answer: 'Preguiça', clues: const [
    'Sou famosa por ser bem devagar.',
    'Vivo pendurada em árvores nas florestas tropicais.',
    'Às vezes cresce até um tipo de alga verde no meu pelo.',
    'Meu nome também é usado para descrever quem não quer fazer nada.',
  ]),
  GuessingItem(category: _animal, answer: 'Abelha', clues: const [
    'Vivo em colmeias organizadas com uma rainha.',
    'Ajudo as flores a se reproduzirem.',
    'Produzo mel.',
    'Se eu picar, posso perder meu ferrão.',
  ]),

  GuessingItem(category: _objeto, answer: 'Guarda-chuva', clues: const [
    'Uso as pessoas em dias de chuva.',
    'Fico fechado a maior parte do tempo, guardado em algum canto.',
    'Tenho uma haste e várias varetas que se abrem.',
    'Protejo a cabeça da água que cai do céu.',
  ]),
  GuessingItem(category: _objeto, answer: 'Relógio', clues: const [
    'Ninguém sai de casa sem saber onde eu estou (ou olhar pro celular).',
    'Tenho ponteiros ou números que mudam sem parar.',
    'Posso estar na parede, no pulso ou no bolso.',
    'Minha função é marcar as horas.',
  ]),
  GuessingItem(category: _objeto, answer: 'Chave', clues: const [
    'Sou pequena, mas sem mim ninguém entra em casa.',
    'Costumo andar num chaveiro, às vezes com vários amigos.',
    'Giro dentro de uma fechadura.',
    'Se me perder, você fica trancado do lado de fora.',
  ]),
  GuessingItem(category: _objeto, answer: 'Escova de dentes', clues: const [
    'Uso pasta comigo todos os dias, de manhã e à noite.',
    'Tenho cerdas macias na ponta.',
    'Fico no banheiro, geralmente perto da pia.',
    'Sirvo para deixar o sorriso brilhando.',
  ]),
  GuessingItem(category: _objeto, answer: 'Mala', clues: const [
    'Fico guardada a maior parte do ano, esperando a hora certa.',
    'Tenho rodinhas e uma alça para me puxar.',
    'As pessoas me enchem de roupas antes de uma viagem.',
    'Você provavelmente tem uma no porta-malas agora!',
  ]),
  GuessingItem(category: _objeto, answer: 'Óculos de sol', clues: const [
    'Uso quando o dia está muito claro.',
    'Tenho lentes escuras e duas hastes.',
    'Ficou famoso em capas de revista e praias.',
    'Protejo seus olhos do sol forte.',
  ]),
  GuessingItem(category: _objeto, answer: 'Bússola', clues: const [
    'Ajudo viajantes e exploradores a não se perderem.',
    'Tenho uma agulha que sempre aponta para o norte.',
    'Fui muito usada antes do GPS existir.',
    'Meu nome também vira apelido para quem "te orienta" na vida.',
  ]),
  GuessingItem(category: _objeto, answer: 'Pipoca', clues: const [
    'Estouro quando fico muito quente.',
    'Sou parceira inseparável do cinema.',
    'Venho de um tipo especial de milho.',
    'Fico fofinha e branca depois de estourar.',
  ]),

  GuessingItem(category: _personagem, answer: 'Mickey Mouse', clues: const [
    'Sou o símbolo de um parque temático famoso.',
    'Uso luvas brancas e sapatos grandes e amarelos.',
    'Minha namorada se chama Minnie.',
    'Sou um rato criado por Walt Disney.',
  ]),
  GuessingItem(category: _personagem, answer: 'Harry Potter', clues: const [
    'Tenho uma cicatriz em forma de raio na testa.',
    'Estudo em uma escola de magia chamada Hogwarts.',
    'Meus melhores amigos são Rony e Hermione.',
    'Uso óculos redondos e uma varinha mágica.',
  ]),
  GuessingItem(category: _personagem, answer: 'Homem-Aranha', clues: const [
    'Ganhei meus poderes depois de ser picado por um bicho.',
    'Balanço entre prédios usando teias.',
    'Meu nome verdadeiro é Peter Parker.',
    'Meu uniforme é vermelho e azul.',
  ]),
  GuessingItem(category: _personagem, answer: 'Cinderela', clues: const [
    'Perdi um sapatinho de cristal numa festa à meia-noite.',
    'Minha madrasta e irmãs eram bem cruéis comigo.',
    'Uma fada madrinha transformou uma abóbora na minha carruagem.',
    'Sou uma princesa da Disney.',
  ]),
  GuessingItem(category: _personagem, answer: 'Woody', clues: const [
    'Sou um brinquedo cowboy que fala quando puxam meu cordão.',
    'Tenho um amigo espacial chamado Buzz Lightyear.',
    'Pertenço a um menino chamado Andy.',
    'Apareço em "Toy Story".',
  ]),
  GuessingItem(category: _personagem, answer: 'Bob Esponja', clues: const [
    'Moro em uma casa em formato de abacaxi.',
    'Trabalho fritando hambúrgueres no Siri Cascudo.',
    'Meu melhor amigo é uma estrela-do-mar chamada Patrick.',
    'Sou uma esponja amarela que mora no fundo do mar.',
  ]),
  GuessingItem(category: _personagem, answer: 'Mônica', clues: const [
    'Sou brava quando mexem com meu coelho de pelúcia Sansão.',
    'Tenho um dente de coelho que me deixou com esse apelido.',
    'Meus amigos são Cebolinha, Cascão e Magali.',
    'Sou personagem de Maurício de Sousa.',
  ]),
  GuessingItem(category: _personagem, answer: 'Batman', clues: const [
    'Sou um super-herói que não tem superpoderes de verdade.',
    'Moro em uma mansão com meu mordomo Alfred.',
    'Meu maior inimigo usa maquiagem branca e sorriso assustador.',
    'Uso uma capa preta e moro em Gotham City.',
  ]),

  GuessingItem(category: _lugar, answer: 'Torre Eiffel', clues: const [
    'Fico em uma capital europeia.',
    'Sou feita inteiramente de ferro.',
    'À noite, fico iluminada e brilho na cidade.',
    'Sou o símbolo mais famoso de Paris.',
  ]),
  GuessingItem(category: _lugar, answer: 'Grande Muralha da China', clues: const [
    'Sou tão grande que dizem que dá para me ver do espaço.',
    'Fui construída ao longo de séculos para proteger um império.',
    'Serpenteio por montanhas por milhares de quilômetros.',
    'Estou localizada na China.',
  ]),
  GuessingItem(category: _lugar, answer: 'Amazônia', clues: const [
    'Sou considerada o "pulmão do mundo".',
    'Tenho a maior biodiversidade do planeta.',
    'Um rio gigantesco corta minha área.',
    'Sou a maior floresta tropical do mundo, no Brasil e países vizinhos.',
  ]),
  GuessingItem(category: _lugar, answer: 'Disney', clues: const [
    'Sou um lugar cheio de personagens de desenho animado.',
    'Tenho castelos, montanhas-russas e desfiles.',
    'Fico principalmente na Flórida e na Califórnia, nos EUA.',
    'Sou considerado "o lugar mais feliz do mundo".',
  ]),
  GuessingItem(category: _lugar, answer: 'Cristo Redentor', clues: const [
    'Fico no topo de um morro chamado Corcovado.',
    'Tenho os braços abertos, olhando para a cidade.',
    'Sou uma das Sete Maravilhas do Mundo Moderno.',
    'Estou no Rio de Janeiro.',
  ]),

  GuessingItem(category: _profissao, answer: 'Bombeiro', clues: const [
    'Uso um capacete e uma roupa especial resistente ao calor.',
    'Ando em um caminhão vermelho bem grande.',
    'Uso mangueiras para apagar incêndios.',
    'Também resgato gatinhos presos em árvores.',
  ]),
  GuessingItem(category: _profissao, answer: 'Astronauta', clues: const [
    'Uso um traje especial e capacete com viseira.',
    'Viajo em um foguete.',
    'Posso flutuar porque não tenho gravidade no meu trabalho.',
    'Já fui até a Lua ou trabalho numa estação espacial.',
  ]),
  GuessingItem(category: _profissao, answer: 'Professor', clues: const [
    'Trabalho todos os dias com giz, caderno ou lousa digital.',
    'Corrijo provas e passo lição de casa.',
    'Ajudo crianças e jovens a aprender coisas novas.',
    'Trabalho numa escola.',
  ]),
  GuessingItem(category: _profissao, answer: 'Piloto de avião', clues: const [
    'Trabalho a milhares de metros de altura.',
    'Uso um uniforme com quatro listras douradas na manga.',
    'Fico numa cabine cheia de botões chamada cockpit.',
    'Levo passageiros de um lugar para o outro voando.',
  ]),
  GuessingItem(category: _profissao, answer: 'Chef de cozinha', clues: const [
    'Uso um chapéu branco alto no trabalho.',
    'Crio pratos novos e cuido de uma cozinha inteira.',
    'Você já me viu mandando bem em programas de culinária.',
    'Cozinho profissionalmente em restaurantes.',
  ]),

  GuessingItem(category: _pessoa, answer: 'Pelé', clues: const [
    'Sou considerado um dos maiores jogadores de futebol da história.',
    'Fui tricampeão mundial com a seleção brasileira.',
    'Fiz mais de mil gols na carreira.',
    'Fiquei conhecido como "Rei do Futebol".',
  ]),
  GuessingItem(category: _pessoa, answer: 'Ayrton Senna', clues: const [
    'Fui um piloto brasileiro de Fórmula 1.',
    'Fui tricampeão mundial no automobilismo.',
    'Meu capacete tinha as cores amarelo, verde e azul.',
    'Morri em um acidente em Ímola, na Itália, em 1994.',
  ]),
  GuessingItem(category: _pessoa, answer: 'Albert Einstein', clues: const [
    'Sou considerado um dos maiores gênios da ciência.',
    'Criei a teoria da relatividade.',
    'Fiquei famoso pelo meu cabelo bagunçado e a língua para fora numa foto.',
    'Ganhei o prêmio Nobel de Física.',
  ]),
];
