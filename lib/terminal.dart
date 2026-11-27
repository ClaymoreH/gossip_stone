import 'dart:io';
import 'dart:math';

class Terminal {
  static int get width =>
      stdout.hasTerminal ? stdout.terminalColumns : 80;

  static void clear() {
    stdout.write('\x1b[2J\x1b[H');
  }

  static void center(String text) {
    int padding = max(0, (width - text.runes.length) ~/ 2);
    print('${' ' * padding}$text');
  }

  static void art(String source) {
    List<String> rows = source.split('\n');

    int artWidth = 0;

    for (final row in rows) {
      artWidth = max(artWidth, row.runes.length);
    }

    int padding = max(0, (width - artWidth) ~/ 2);

    for (final row in rows) {
      print('${' ' * padding}$row');
    }
  }

  static void divider() {
    center('─' * min(60, width));
  }

  static void pause() {
    stdout.write('\nPressione ENTER para continuar...');
    stdin.readLineSync();
  }
} 
