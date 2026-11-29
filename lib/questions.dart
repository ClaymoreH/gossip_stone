import 'artwork.dart';

class Question {
  final String prompt, explanation, art;
  final List<String> options;
  final int answer;
  const Question(this.prompt,this.options,this.answer,this.explanation,this.art);
}

const chapters = <List<Question>>[
  [
    Question('Ao retirar a Master Sword, Link permanece selado por sete anos. Por quê?', ['Ganondorf o amaldiçoou','A espada exigia um sacrifício','Ele ainda era jovem demais para ser o Herói do Tempo','Zelda o enviou ao futuro'],2,'Rauru explica que Link ainda não tinha idade para cumprir seu destino.',Artwork.sword),

    Question('Qual deusa estabeleceu as leis que governam Hyrule?', ['Din','Nayru','Farore','Hylia'],1,'Din criou a terra, Nayru estabeleceu as leis e Farore criou a vida.',Artwork.triforce2),

    Question('No Forest Temple, quem desperta como sábia após a derrota de Phantom Ganon?', ['Saria','Malon','Impa','Nabooru'],0,'Saria é a sábia da floresta.',Artwork.sagesMedallions),

    Question('Qual instrumento permite a Link abrir a Door of Time ao tocar a Song of Time, após reunir as pedras espirituais?', ['Fairy Ocarina','Goron Drums','Goddess Harp','Ocarina of Time'],3,'Zelda entrega a Ocarina of Time durante sua fuga do castelo.',Artwork.zelda),

    Question('No confronto final, qual fragmento da Triforce está associado a Ganondorf?', ['Sabedoria','Coragem','Poder','Tempo'],2,'Ganondorf possui a Triforce do Poder.',Artwork.ganondorf),
  ],
  [
    Question('O que Link precisa fazer para desacelerar o fluxo do tempo em Termina?', ['Tocar a Song of Double Time','Tocar a Inverted Song of Time','Vestir a Mask of Truth','Dormir no Stock Pot Inn'],1,'A Inverted Song of Time é a Song of Time tocada ao contrário.',Artwork.clock),

    Question('Qual é a função dos quatro gigantes na batalha final de Termina?', ['Restaurar a ocarina','Destruir Clock Town','Impedir a queda da Lua','Criar a Fierce Deity Mask'],2,'Os gigantes seguram a Lua quando são convocados pela Oath to Order.',Artwork.moon),

    Question('Na missão de Anju e Kafei, qual máscara resulta da união das máscaras do Sol e da Lua?', ['Couple’s Mask','Keaton Mask','All-Night Mask','Mask of Truth'],0,'A Couple’s Mask simboliza a união dos dois personagens.',Artwork.zoraMask),

    Question('Qual espírito é curado pela Song of Healing para que Link obtenha a Goron Mask?', ['Mikau','Sharp','Flat','Darmani'],3,'Darmani era um herói Goron que morreu tentando salvar seu povo.',Artwork.goronMask),

    Question('Qual melodia convoca os gigantes após Link libertá-los dos templos?', ['Song of Healing','Oath to Order','Song of Storms','Sonata of Awakening'],1,'A Oath to Order reúne os gigantes para deter a Lua.',Artwork.dekuMask),
  ],
  [
    Question('Em Ocarina of Time, qual item permite ouvir os rumores das Gossip Stones?', ['Lens of Truth','Stone of Agony','Mask of Truth','Bunny Hood'],2,'A Mask of Truth permite compreender os rumores das pedras.',Artwork.stone),

    Question('Qual personagem ensina a Song of Storms a Link adulto, após ter ouvido a mesma música de Link criança?', ['Guru-Guru','Kaepora Gaebora','Rauru','Ingo'],0,'O músico do moinho participa de um paradoxo temporal.',Artwork.fonografo),

    Question('Em Majora’s Mask, qual máscara permite que Link permaneça acordado durante as longas histórias da avó de Anju?', ['Bremen Mask','Garo Mask','Gibdo Mask','All-Night Mask'],3,'A All-Night Mask impede que Link adormeça durante as histórias.',Artwork.kafeiAnju),

    Question('Em Ocarina of Time, qual chefe do Shadow Temple é revelado com a ajuda da Lens of Truth?', ['Volvagia','Bongo Bongo','Morpha','Twinrova'],1,'A Lens of Truth revela o corpo invisível de Bongo Bongo.',Artwork.poeColletor),

    Question('Na Lua, qual recompensa Link recebe após entregar as vinte máscaras não transformadoras às crianças?', ['Giant’s Mask','Mask of Scents','Fierce Deity Mask','Captain’s Hat'],2,'A Fierce Deity Mask é obtida após completar as trocas e desafios das crianças da Lua.',Artwork.deity),
  ],
];
