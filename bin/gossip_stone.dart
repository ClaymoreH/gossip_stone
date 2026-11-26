import 'dart:io';

void main() {
  print('Gossip Stone: Secrets of Hyrule and Termina');

  stdout.write('Digite seu nome: ');
  String nome = stdin.readLineSync() ?? '';

  int pontos = 0;

  List<Map<String, dynamic>> perguntas = [
    {
      'pergunta': 'Qual é o nome do protagonista de Zelda?',
      'alternativas': ['Zelda', 'Link', 'Ganondorf', 'Skull Kid'],
      'resposta': 'B'
    },
    {
      'pergunta': 'Qual instrumento Link utiliza em Ocarina of Time?',
      'alternativas': ['Harpa', 'Flauta', 'Ocarina', 'Tambor'],
      'resposta': 'C'
    },
    {
      'pergunta': 'Qual é o nome do reino de Ocarina of Time?',
      'alternativas': ['Hyrule', 'Termina', 'Lorule', 'Holodrum'],
      'resposta': 'A'
    },
    {
      'pergunta': 'Quantos dias Link possui em Majora\'s Mask antes da queda da Lua?',
      'alternativas': ['Um', 'Dois', 'Cinco', 'Três'],
      'resposta': 'D'
    },
    {
      'pergunta': 'Qual é o nome da fada que acompanha Link em Ocarina of Time?',
      'alternativas': ['Tatl', 'Navi', 'Tael', 'Fi'],
      'resposta': 'B'
    }
  ];

  List<String> letras = ['A', 'B', 'C', 'D'];

  print('\nBem-vindo, $nome!');

  for (int i = 0; i < perguntas.length; i++) {
    print('\nPergunta ${i + 1}');
    print(perguntas[i]['pergunta']);

    for (int j = 0; j < 4; j++) {
      print('${letras[j]}) ${perguntas[i]['alternativas'][j]}');
    }

    stdout.write('Resposta: ');
    String resposta = stdin.readLineSync()?.trim().toUpperCase() ?? '';

    if (resposta == perguntas[i]['resposta']) {
      print('Resposta correta!');
      pontos++;
    } else {
      print('Resposta incorreta!');
      print('Alternativa correta: ${perguntas[i]['resposta']}');
    }
  }

  print('\nQuiz finalizado!');
  print('$nome, você acertou $pontos de ${perguntas.length} perguntas.');

  if (pontos == perguntas.length) {
    print('Excelente! Você conhece muito sobre Zelda!');
  } else if (pontos >= 3) {
    print('Muito bem!');
  } else {
    print('Continue praticando!');
  }
}
