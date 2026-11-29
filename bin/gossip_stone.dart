import 'package:gossip_stone/artwork.dart';
import 'package:gossip_stone/terminal.dart';
import 'package:gossip_stone/game.dart';

void main() {
  while(true) {
    Terminal.clear();
    Terminal.divider();
    Terminal.center('G O S S I P   S T O N E',Terminal.gold);
    Terminal.center('Secrets of Hyrule and Termina');
    Terminal.divider();
    Terminal.art(Artwork.stone);
    Terminal.center('Boing-oing!',Terminal.gold);
    Terminal.center('Dizem que toda lenda guarda um segredo...');
    print('\n  [1] Ouvir os rumores\n  [2] Como jogar\n  [3] Créditos\n  [0] Partir');
    final option=Terminal.choose('  > ',['1','2','3','0']);
    if(option==null || option=='0') break;
    Terminal.clear();
    if(option=='1') {
      Terminal.art(Artwork.link,Terminal.green);
      Terminal.type('Um viajante... Como devo chamá-lo?');
      var name=Terminal.read('Seu nome: ');
      while(name!=null && name.isEmpty) { name=Terminal.read('Digite seu nome: '); }
      if(name==null) break;
      Terminal.type('Então, $name... vamos descobrir sua sabedoria.',Terminal.gold);
      Terminal.pause();
      do { play(name!); } while(Terminal.choose('Jogar novamente? [S/N] ',['S','N'])=='S');
    } else if(option=='2') {
      Terminal.art(Artwork.fairy,Terminal.blue);
      print('Responda aos 15 rumores usando A, B, C ou D.\nCada acerto vale um ponto. Os corações representam sua sabedoria acumulada.\nAs perguntas são embaralhadas dentro de cada capítulo.\nApós cada resposta, você verá uma explicação.');
      Terminal.pause();
    } else {
      Terminal.art(Artwork.triforce,Terminal.gold);
      Terminal.center('Gossip Stone — Desenvolvimento Mobile');
      Terminal.center('Desafio 2 — Dart');
      Terminal.center('Maria Fernanda de Sousa Costa');
      Terminal.center('Projeto de fã inspirado em The Legend of Zelda.');
      Terminal.pause();
    }
  }
  Terminal.clear();
  Terminal.center('Que as deusas iluminem seu caminho.',Terminal.gold);
}
