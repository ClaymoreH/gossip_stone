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
  static int get artHeight => max(15, min(40, height - 14));
  static int get artWidth => max(1, min(100, width - 4));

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

  // Identificar espaços vazios
  static bool isBlank(int c) {
    return c == 32 || c == 0x2800 || c == 13 || c == 9;
  }

  // Remover margens vazias das artes
  static List<List<int>> trimArt(String source) {
    final rows = source
        .replaceAll('\r', '')
        .split('\n')
        .map((row) => row.runes.toList())
        .toList();

    while (rows.isNotEmpty && rows.first.every(isBlank)) {
      rows.removeAt(0);
    }

    while (rows.isNotEmpty && rows.last.every(isBlank)) {
      rows.removeLast();
    }

    if (rows.isEmpty) return [];

    int left = rows.fold<int>(0, (a, b) => max(a, b.length));
    int right = 0;

    for (final row in rows) {
      for (int x = 0; x < row.length; x++) {
        if (!isBlank(row[x])) {
          left = min(left, x);
          right = max(right, x);
        }
      }
    }

    return rows.map((row) {
      return List<int>.generate(right - left + 1, (x) {
        final index = x + left;
        return index < row.length ? row[index] : 32;
      });
    }).toList();
  }

  // Exibir e redimensionar artes
  static void art(String source, [String color = silver]) {
    final cells = trimArt(source);

    if (cells.isEmpty) return;

    final w = cells.first.length;
    final h = cells.length;

    if (w == 0) return;

    // Identificar artes Braille
    final braille = cells.expand((r) => r).every(
      (c) => isBlank(c) || (c >= 0x2800 && c <= 0x28ff),
    );

    // Preservar artes ASCII tradicionais
    if (!braille) {
      final padding = max(0, (width - w) ~/ 2);

      for (final row in cells) {
        print(paint('${' ' * padding}${String.fromCharCodes(row)}', color));
      }

      return;
    }

    // Calcular escala proporcional
    // A altura possui um limite mínimo para evitar artes minúsculas
    final scale = min(
      1.0,
      min(artWidth / w, artHeight / h),
    );

    final tw = max(1, (w * scale).round());
    final th = max(1, (h * scale).round());

    final padding = max(0, (width - tw) ~/ 2);

    // Preservar artes que já cabem na área disponível
    if (scale == 1.0) {
      for (final row in cells) {
        print(paint('${' ' * padding}${String.fromCharCodes(row)}', color));
      }

      return;
    }

    // Organização dos pontos Braille
    const dots = [
      [1, 8],
      [2, 16],
      [4, 32],
      [64, 128],
    ];

    // Dimensões em pontos
    final sourceWidth = w * 2;
    final sourceHeight = h * 4;

    final targetWidth = tw * 2;
    final targetHeight = th * 4;

    // Verificar se um ponto está preenchido
    bool pixel(int x, int y) {
      if (x < 0 || y < 0 ||
          x >= sourceWidth || y >= sourceHeight) {
        return false;
      }

      final c = cells[y ~/ 4][x ~/ 2];

      return c >= 0x2800 &&
          c <= 0x28ff &&
          ((c - 0x2800) & dots[y % 4][x % 2]) != 0;
    }

    // Calcular a densidade dos pontos
    double density(int x, int y) {
      final sx = x * sourceWidth / targetWidth;
      final sy = y * sourceHeight / targetHeight;

      final ex = (x + 1) * sourceWidth / targetWidth;
      final ey = (y + 1) * sourceHeight / targetHeight;

      double filled = 0;
      double total = 0;

      for (int py = sy.floor(); py < ey.ceil(); py++) {
        for (int px = sx.floor(); px < ex.ceil(); px++) {
          final wx = max(0.0, min(ex, px + 1.0) - max(sx, px.toDouble()));
          final wy = max(0.0, min(ey, py + 1.0) - max(sy, py.toDouble()));

          final area = wx * wy;

          total += area;

          if (pixel(px, py)) {
            filled += area;
          }
        }
      }

      return total == 0 ? 0.0 : filled / total;
    }

    // Ajustar a densidade conforme a redução
    final threshold = max(0.10, min(0.30, scale * 0.35));

    final rendered = <String>[];
    bool hasPixels = false;

    // Reconstruir a arte
    for (int y = 0; y < th; y++) {
      final line = StringBuffer();

      for (int x = 0; x < tw; x++) {
        int bits = 0;

        for (int dy = 0; dy < 4; dy++) {
          for (int dx = 0; dx < 2; dx++) {
            final px = x * 2 + dx;
            final py = y * 4 + dy;

            if (density(px, py) >= threshold) {
              bits |= dots[dy][dx];
            }
          }
        }

        if (bits != 0) {
          hasPixels = true;
        }

        line.writeCharCode(0x2800 + bits);
      }

      rendered.add(line.toString());
    }

    // Caso a redução elimine completamente a arte,
    // exibir o desenho original
    if (!hasPixels) {
      final originalPadding = max(0, (width - w) ~/ 2);

      for (final row in cells) {
        print(paint('${' ' * originalPadding}${String.fromCharCodes(row)}', color));
      }

      return;
    }

    // Exibir a arte redimensionada
    for (final row in rendered) {
      print(paint('${' ' * padding}$row', color));
    }
  }
}
