import 'artwork.dart';
import 'questions.dart';
import 'terminal.dart';

void play(String name) {
  const titles = ['The Hero of Time','The Terrible Fate','The Mask of Truth'];
  const colors = [Terminal.green,Terminal.purple,Terminal.gold];
  const letters = ['A','B','C','D'];
  final total = chapters.fold<int>(0,(sum,c)=>sum+c.length);
  var score=0, number=0;
  for(var c=0;c<chapters.length;c++) {
    Terminal.clear();
    Terminal.center('CAPÍTULO ${c+1}',colors[c]);
    Terminal.art([Artwork.triforce,Artwork.mask,Artwork.ocarina][c],colors[c]);
    Terminal.center(titles[c],colors[c]);
    Terminal.pause();
    final questions=chapters[c].toList()..shuffle();
    for(final q in questions) {
      number++;
      Terminal.clear();
      Terminal.center('GOSSIP STONE  •  $number/$total',Terminal.gold);
      Terminal.divider();
      Terminal.center('${titles[c]}  |  Sabedoria: $score',colors[c]);
      Terminal.center('${'♥ ' * minHearts(score)}${'♡ ' * (5-minHearts(score))}',Terminal.red);
      Terminal.art(q.art,colors[c]);
      print(Terminal.paint('Dizem que...',Terminal.gold));
      print(q.prompt);
      for(var i=0;i<q.options.length;i++) { print('  [${letters[i]}] ${q.options[i]}'); }
      final answer=Terminal.choose('Sua resposta: ',letters);
      if(answer==null) return;
      if(letters.indexOf(answer)==q.answer) { score++; print(Terminal.paint('◆ Segredo revelado!',Terminal.green)); }
      else { print(Terminal.paint('Rumor incorreto. Resposta: ${letters[q.answer]} — ${q.options[q.answer]}',Terminal.red)); }
      print(q.explanation);
      Terminal.pause();
    }
  }
  Terminal.clear();
  Terminal.art(score==total?Artwork.triforce:Artwork.rupee,Terminal.gold);
  final rank=score==total?'Hero of Time':score>=12?'Sage of Hyrule':score>=9?'Knight of Hyrule':score>=5?'Traveler of Termina':'Deku Scrub';
  Terminal.center('$name — $rank',Terminal.gold);
  Terminal.center('Segredos revelados: $score/$total');
  Terminal.center('Sabedoria: ${(100*score/total).round()}%');
  Terminal.type(score==total?'Nenhum segredo escapou de você!':score>=9?'Sua sabedoria é digna das lendas.':'Ainda há muitos rumores para descobrir.');
  Terminal.pause();
}
int minHearts(int score) => (score~/3).clamp(0,5).toInt();
