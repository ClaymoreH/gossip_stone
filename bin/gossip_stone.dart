import 'dart:io';
import '../lib/artwork.dart';
import '../lib/questions.dart';
import '../lib/terminal.dart';

void main() {
  Terminal.clear();

  Terminal.art(Artwork.stone);
  Terminal.center('GOSSIP STONE');
  Terminal.center('Secrets of Hyrule and Termina');
  Terminal.divider();

  stdout.write('\nDigite seu nome: ');
  String nome = stdin.readLineSync()?.trim() ?? '';

  while (nome.isEmpty) {
    stdout.write('Digite um nome válido: ');
    nome = stdin.readLineSync()?.trim() ?? '';
  }

  int pontos = 0;

  List<String> letras = ['A', 'B', 'C', 'D'];

  // Reunir todas as perguntas dos capítulos
  List<Question> perguntas = [];

  for (final chapter in chapters) {
    perguntas.addAll(chapter);
  }

  print('\nBem-vindo, $nome!');
  print('Descubra os segredos de Hyrule e Termina.');

  Terminal.pause();

  // Executar o quiz
  for (int i = 0; i < perguntas.length; i++) {
    Terminal.clear();

    Question pergunta = perguntas[i];

    Terminal.center('GOSSIP STONE');
    Terminal.divider();
    Terminal.center('Pergunta ${i + 1}/${perguntas.length}');
    Terminal.center('Pontuação: $pontos');

    Terminal.art(pergunta.art);

    print('\nDizem que...');
    print(pergunta.prompt);
    print('');

    for (int j = 0; j < pergunta.options.length; j++) {
      print('[${letras[j]}] ${pergunta.options[j]}');
    }

    String resposta = lerResposta();

    if (resposta == letras[pergunta.answer]) {
      print('\nResposta correta!');
      pontos++;
    } else {
      print('\nResposta incorreta!');
      print('Alternativa correta: ${letras[pergunta.answer]}');
      print(pergunta.options[pergunta.answer]);
    }

    print(pergunta.explanation);

    Terminal.pause();
  }

  mostrarResultado(nome, pontos, perguntas.length);
}

// Validar a resposta do jogador
String lerResposta() {
  List<String> letras = ['A', 'B', 'C', 'D'];

  while (true) {
    stdout.write('\nSua resposta: ');

    String? resposta = stdin.readLineSync();

    if (resposta == null) exit(0);

    resposta = resposta.trim().toUpperCase();

    if (letras.contains(resposta)) {
      return resposta;
    }

    print('Alternativa inválida. Escolha A, B, C ou D.');
  }
}
 
// Apresentar o resultado final
void mostrarResultado(String nome, int pontos, int total) {
  Terminal.clear();

  Terminal.art(Artwork.triforce);
  Terminal.center('QUIZ FINALIZADO');
  Terminal.divider();

  Terminal.center('Jogador: $nome');
  Terminal.center('Acertos: $pontos/$total');
  Terminal.center('Desempenho: ${(pontos / total * 100).round()}%');

  print('');

  if (pontos == total) {
    Terminal.center('Excelente! Você revelou todos os segredos!');
  } else if (pontos >= 10) {
    Terminal.center('Você conhece muito sobre Hyrule e Termina!');
  } else if (pontos >= 5) {
    Terminal.center('Muito bem! Ainda existem segredos para descobrir.');
  } else {
    Terminal.center('Sua jornada está apenas começando.');
  }
} 
