// game.dart
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:tetris/features/game/src/blocks/block_setting.dart';
import 'blocks/blocks.dart';
import 'board.dart';

final class Game extends ChangeNotifier {
  late Board board;

  late Block currentBlock; // текущий блок
  late Block nextBlock; // следующий блок

  bool _isGameOver = false;
  int score = 0;

  bool isPaused = false;
  // int _level = 1;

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
  }

  /// Текущий уровень
  // int get level => _level;

  // set level(int lvl) {
  //   _level = lvl.clamp(1, 3);
  // }

  /// Вычисляем задержку падения блока в зависимости от уровня
  int get stepDelay => 500 ~/ level;

  /// Обновление текущего блока
  void updateBlock(Block block) {
    currentBlock = block;
    notifyListeners();
  }

  /// Обновление счета и уровня
  void updateScore() {
    score += 10;

    // Устанавливаем уровень по score
    if (score < 50) {
      level = 1;
    } else if (score < 100) {
      level = 2;
    } else {
      level = 3;
    }

    notifyListeners();
  }

  /// Генерация нового блока
  Block newBlock() {
    currentBlock = nextBlock;
    nextBlock = getNewRandomBlock();
    return currentBlock;
  }

  /// Метод запуска игрового цикла
  Future<void> start() async {
    while (!_isGameOver) {
      nextStep();
      await Future.delayed(Duration(milliseconds: stepDelay));
    }

    onGameOver(score.toString());
  }

  /// Перезапуск игры
  Future<void> restart() async {
    _isGameOver = false;
    score = 0;
    level = 1;

    currentBlock = getNewRandomBlock();
    nextBlock = getNewRandomBlock();

    board = Board(
      currentBlock: currentBlock,
      newBlockFunc: newBlock,
      updateScore: updateScore,
      updateBlock: updateBlock,
      gameOver: gameOver,
    );

    start();
  }

  bool get isGameOver => _isGameOver;

  void gameOver() {
    _isGameOver = true;
    onGameOver(score.toString());
  }

  /// Игровой шаг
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
      notifyListeners();
    }
  }
}
