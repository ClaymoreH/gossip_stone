import 'dart:io';
import 'dart:math';

class Terminal {
  static const reset = '\x1b[0m', gold = '\x1b[38;5;220m', green = '\x1b[92m', red = '\x1b[91m', purple = '\x1b[95m', silver = '\x1b[37m', blue = '\x1b[96m';
  static int get width => stdout.hasTerminal ? stdout.terminalColumns : 80;
  static int get height => stdout.hasTerminal ? stdout.terminalLines : 40;
  static int get artHeight => max(1, min(22, height - 19));
  static int get artWidth => max(1, min(70, width - 4));
  static String paint(String s, String color) => stdout.hasTerminal ? '$color$s$reset' : s;
  static void clear() { if (stdout.hasTerminal) stdout.write('\x1b[2J\x1b[H'); }
  static void center(String s, [String color = silver]) => print(paint('${' ' * max(0, (width - s.runes.length) ~/ 2)}$s', color));
  static void divider() => center('─' * artWidth, gold);
  static void type(String s, [String color = silver]) {
    if (!stdout.hasTerminal) { print(s); return; }
    stdout.write(color);
    for (final c in s.runes) { stdout.write(String.fromCharCode(c)); sleep(const Duration(milliseconds: 8)); }
    stdout.writeln(reset);
  }
  static String? read(String prompt) { stdout.write(paint(prompt, gold)); return stdin.readLineSync()?.trim(); }
  static void pause() { read('\nENTER para continuar...'); }
  static String? choose(String prompt, List<String> options) {
    while (true) { final s = read(prompt)?.toUpperCase(); if (s == null || options.contains(s)) return s; print(paint('Escolha uma opção válida.', red)); }
  }
  static void art(String source, [String color = silver]) {
    var rows = source.split('\n');
    while (rows.isNotEmpty && rows.first.trim().isEmpty) { rows.removeAt(0); }
    while (rows.isNotEmpty && rows.last.trim().isEmpty) { rows.removeLast(); }
    if (rows.isEmpty) return;
    var cells = rows.map((s) => s.runes.toList()).toList();
    final w = cells.fold<int>(0, (a,b) => max(a,b.length));
    final h = cells.length;
    final scale = min(1.0, min(artWidth / w, artHeight / h));
    final tw = max(1,(w*scale).floor()), th = max(1,(h*scale).floor());
    final braille = cells.expand((r)=>r).every((c)=>c==32 || (c>=0x2800 && c<=0x28ff));
    const dots = [[1,8],[2,16],[4,32],[64,128]];
    int cell(int x,int y) => x < cells[y].length ? cells[y][x] : 32;
    bool pixel(int x,int y) { final c=cell(x~/2,y~/4); return c>=0x2800 && ((c-0x2800)&dots[y%4][x%2])!=0; }
    final top = (artHeight-th)~/2;
    for(var i=0;i<top;i++) { print(''); }
    for(var y=0;y<th;y++) {
      final line=StringBuffer();
      for(var x=0;x<tw;x++) {
        if (braille && scale<1) {
          var bits=0;
          for(var dy=0;dy<4;dy++) { for(var dx=0;dx<2;dx++) {
            final sx=min(w*2-1,((x*2+dx)*w/tw).floor());
            final sy=min(h*4-1,((y*4+dy)*h/th).floor());
            if(pixel(sx,sy)) bits|=dots[dy][dx];
          }}
          line.writeCharCode(0x2800+bits);
        } else { line.writeCharCode(cell((x*w/tw).floor(),(y*h/th).floor())); }
      }
      center(line.toString(),color);
    }
    for(var i=0;i<artHeight-th-top;i++) { print(''); }
  }
}
