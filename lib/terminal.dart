import 'dart:io';
import 'dart:math';

class Terminal {
  // Cores do terminal
  static const reset = '\x1b[0m';
  static const gold = '\x1b[38;5;220m';
  static const green = '\x1b[92m';
  static const red = '\x1b[91m';
  static const purple = '\x1b[95m';
  static const silver = '\x1b[37m';
  static const blue = '\x1b[96m';

  // Dimensões do terminal
  static int get width =>
      stdout.hasTerminal ? stdout.terminalColumns : 80;

  static int get height =>
      stdout.hasTerminal ? stdout.terminalLines : 40;

  // Dimensões reservadas para as artes
  static int get artHeight => max(12, min(22, height - 10));
  static int get artWidth => max(1, min(70, width - 4));

  // Aplicar cores
  static String paint(String s, String color) {
    return stdout.hasTerminal ? '$color$s$reset' : s;
  }

  // Limpar a tela
  static void clear() {
    if (stdout.hasTerminal) {
      stdout.write('\x1b[2J\x1b[H');
    }
  }

  // Centralizar texto
  static void center(String s, [String color = silver]) {
    final padding = max(0, (width - s.runes.length) ~/ 2);
    print(paint('${' ' * padding}$s', color));
  }

  // Linha divisória
  static void divider() {
    center('─' * artWidth, gold);
  }

  // Efeito de digitação
  static void type(String s, [String color = silver]) {
    if (!stdout.hasTerminal) {
      print(s);
      return;
    }

    stdout.write(color);

    for (final c in s.runes) {
      stdout.write(String.fromCharCode(c));
      sleep(const Duration(milliseconds: 8));
    }

    stdout.writeln(reset);
  }

  // Ler entrada do jogador
  static String? read(String prompt) {
    stdout.write(paint(prompt, gold));
    return stdin.readLineSync()?.trim();
  }

  // Aguardar confirmação
  static void pause() {
    read('\nENTER para continuar...');
  }

  // Validar opções
  static String? choose(String prompt, List<String> options) {
    while (true) {
      final s = read(prompt)?.toUpperCase();

      if (s == null || options.contains(s)) {
        return s;
      }

      print(paint('Escolha uma opção válida.', red));
    }
  }

  // Exibir e redimensionar artes
  static void art(String source, [String color = silver]) {
    var rows = source.split('\n');

    // Remover linhas vazias das extremidades
    while (rows.isNotEmpty && rows.first.trim().isEmpty) {
      rows.removeAt(0);
    }

    while (rows.isNotEmpty && rows.last.trim().isEmpty) {
      rows.removeLast();
    }

    if (rows.isEmpty) return;

    final cells = rows.map((s) => s.runes.toList()).toList();

    final w = cells.fold<int>(
      0, (a, b) => max(a, b.length),
    );

    final h = cells.length;

    if (w == 0) return;

    // Identificar se a arte utiliza caracteres Braille
    final braille = cells.expand((r) => r).every(
      (c) => c == 32 || (c >= 0x2800 && c <= 0x28ff),
    );

    // Preservar completamente as artes ASCII tradicionais
    if (!braille) {
      final padding = max(0, (width - w) ~/ 2);
      final top = max(0, (artHeight - h) ~/ 2);
      final bottom = max(0, artHeight - h - top);

      for (int i = 0; i < top; i++) {
        print('');
      }

      for (final row in rows) {
        print(paint('${' ' * padding}$row', color));
      }

      for (int i = 0; i < bottom; i++) {
        print('');
      }

      return;
    }

    // Calcular a escala proporcional das artes Braille
    final scale = min(
      1.0,
      min(artWidth / w, artHeight / h),
    );

    final tw = max(1, (w * scale).round());
    final th = max(1, (h * scale).round());

    final padding = max(0, (width - tw) ~/ 2);
    final top = max(0, (artHeight - th) ~/ 2);
    final bottom = max(0, artHeight - th - top);

    // Espaçamento superior
    for (int i = 0; i < top; i++) {
      print('');
    }

    // Se a arte já couber, preservar o desenho original
    if (scale == 1.0) {
      for (final row in rows) {
        print(paint('${' ' * padding}$row', color));
      }

      for (int i = 0; i < bottom; i++) {
        print('');
      }

      return;
    }

    // Organização dos pontos de um caractere Braille
    const dots = [
      [1, 8],
      [2, 16],
      [4, 32],
      [64, 128],
    ];

    // Verificar se determinado ponto está preenchido
    bool pixel(int x, int y) {
      final row = cells[y ~/ 4];
      final column = x ~/ 2;

      if (column >= row.length) return false;

      final c = row[column];

      return c >= 0x2800 &&
          c <= 0x28ff &&
          ((c - 0x2800) & dots[y % 4][x % 2]) != 0;
    }

    // Reconstruir a arte preservando seus contornos
    for (int y = 0; y < th; y++) {
      final line = StringBuffer();

      for (int x = 0; x < tw; x++) {
        int bits = 0;

        for (int dy = 0; dy < 4; dy++) {
          for (int dx = 0; dx < 2; dx++) {
            final sx = ((x * 2 + dx) * w / tw).floor();
            final sy = ((y * 4 + dy) * h / th).floor();

            final ex = min(
              w * 2,
              ((x * 2 + dx + 1) * w / tw).ceil(),
            );

            final ey = min(
              h * 4,
              ((y * 4 + dy + 1) * h / th).ceil(),
            );

            bool filled = false;

            for (int py = sy; py < ey; py++) {
              for (int px = sx; px < ex; px++) {
                if (pixel(px, py)) {
                  filled = true;
                }
              }
            }

            if (filled) {
              bits |= dots[dy][dx];
            }
          }
        }

        line.writeCharCode(0x2800 + bits);
      }

      print(paint('${' ' * padding}${line.toString()}', color));
    }

    // Espaçamento inferior
    for (int i = 0; i < bottom; i++) {
      print('');
    }
  }
}
