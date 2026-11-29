# Gossip Stone — Secrets of Hyrule and Termina

**Trilha:** Desenvolvimento Mobile — Desafio 2

**Integrantes:** [Maria Fernanda de Sousa Costa]

Quiz de terminal em Dart inspirado em The Legend of Zelda: Ocarina of Time e Majora’s Mask. A Gossip Stone apresenta 15 rumores em três capítulos, com quatro alternativas, explicações, pontuação e classificação final.

## Executar

Com Dart SDK 3 instalado, abra o terminal na pasta do projeto:

```bash
dart pub get
dart run
```

Recomenda-se maximizar o terminal e usar uma fonte monoespaçada com suporte a Unicode Braille. Digite 1 para iniciar, informe seu nome e responda com A, B, C ou D (maiúsculas ou minúsculas).

## Exemplo

Qual deusa estabeleceu as leis que governam Hyrule?

A) Din — B) Nayru — C) Farore — D) Hylia

Resposta: B.

## Estrutura

- `bin/gossip_stone.dart`: menu e entrada do programa.
- `lib/game.dart`: capítulos, pontuação e resultados.
- `lib/questions.dart`: lista de perguntas e explicações.
- `lib/artwork.dart`: artes de terminal.
- `lib/terminal.dart`: cores, limpeza, entrada e redimensionamento.
