// game.dart
import 'dart:async';

import 'blocks/blocks.dart';
import 'board.dart';

final class Game {
  late Board board;

  late Block currentBlock; // текущий блок
  late Block nextBlock; // следующий блок

  bool _isGameOver = false;
  int score = 0;
  bool isPaused = true;
  int level = 1;

  final Function(String scores) onGameOver;

  Game({required this.onGameOver}) {
    currentBlock = getNewRandomBlock();
    nextBlock = getNewRandomBlock();

    board = Board(
      currentBlock: currentBlock,
      newBlockFunc: newBlock,
      updateScore: updateScore,
      updateBlock: updateBlock,
      gameOver: gameOver,
    );
    keyboardEventHandler();
  }

  // Метод обновления блока фигуры
  void updateBlock(Block block) {
    currentBlock = block;
  }

  // Метод обновления счета
  void updateScore() {
    score += 10;
    level = switch (score) {
      < 50 => 1,
      < 100 => 2,
      _ => 3,
    };
    switch (score) {
      case < 50:
        level = 1;
      case < 100 when level == 1:
        level = 2;
      case >= 100 when level == 2:
        level = 3;
    }
  }

  // Метод генерации новой фигуры
  Block newBlock() {
    currentBlock = nextBlock;
    nextBlock = getNewRandomBlock();
    return currentBlock;
  }

  // Метод для установки прослушивания нажатий клавиш
  // и передачи ASCII-кода нажатой клавиши на уровень ниже
  void keyboardEventHandler() {}

  // Метод запуска игры
  Future<void> start({required onUpdate}) async {
    // Запускаем игровой цикл
    while (!isGameOver) {
      nextStep();
      printScore();
      await Future.delayed(Duration(milliseconds: 500 ~/ level));
      onUpdate();
    }

    onGameOver(score.toString());
  }

  // Метод вывода текущего счета в игре
  void printScore() {}

  bool get isGameOver => _isGameOver;

  void gameOver() {
    _isGameOver = true;
  }

  // Метод обработки шага игрового цикла
  void nextStep() {
    if (!isPaused) {
      var x = currentBlock.x;
      var y = currentBlock.y;

      if (!board.isFilledBlock(x, y + 1)) {
        board.moveBlock(x, y + 1);
      } else {
        board.clearLine();
        board.savePresentBoardToCpy();
        board.newBlock();
        board.drawBoard();
      }
    }
  }
}
