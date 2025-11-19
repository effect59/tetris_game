// blocks.dart
import 'dart:math';

import 'package:flutter/material.dart';

import 'block.dart';
export 'block.dart';

final class IBlock extends Block {
  IBlock({Color color = Colors.red})
      : super([
          [0, 0, 0, 0],
          [1, 1, 1, 1],
          [0, 0, 0, 0],
          [0, 0, 0, 0],
        ], 'IBlock', color);
}

final class OBlock extends Block {
  OBlock({Color color = Colors.red})
      : super([
          [0, 0, 0, 0],
          [0, 1, 1, 0],
          [0, 1, 1, 0],
          [0, 0, 0, 0],
        ], 'OBlock', color);
}

final class TBlock extends Block {
  TBlock({Color color = Colors.red})
      : super([
          [0, 0, 0, 0],
          [1, 1, 1, 0],
          [0, 1, 0, 0],
          [0, 0, 0, 0],
        ], 'TBlock', color);
}

final class LBlock extends Block {
  LBlock({Color color = Colors.red})
      : super([
          [0, 0, 0, 0],
          [1, 1, 1, 0],
          [1, 0, 0, 0],
          [0, 0, 0, 0],
        ], 'LBlock', color);
}

final class JBlock extends Block {
  JBlock({Color color = Colors.red})
      : super([
          [0, 0, 0, 0],
          [1, 1, 1, 0],
          [0, 0, 1, 0],
          [0, 0, 0, 0],
        ], 'JBlock', color);
}

final class SBlock extends Block {
  SBlock({Color color = Colors.red})
      : super([
          [0, 0, 0, 0],
          [0, 1, 1, 0],
          [1, 1, 0, 0],
          [0, 0, 0, 0],
        ], 'SBlock', color);
}

final class ZBlock extends Block {
  ZBlock({Color color = Colors.red})
      : super([
          [0, 0, 0, 0],
          [1, 1, 0, 0],
          [0, 1, 1, 0],
          [0, 0, 0, 0],
        ], 'ZBlock', color);
}

final class NBlock extends Block {
  NBlock({Color color = Colors.red})
      : super([
          [0, 0, 0, 0],
          [1, 1, 1, 1],
          [0, 1, 1, 0],
          [0, 0, 0, 0],
        ], 'NBlock', color);
}

Block getNewRandomBlock() {
  return defBlocks[Random().nextInt(defBlocks.length)].copyWith();
}

void addBlockInDef(Block block) {
  // Всегда добавляем оригинал
  defBlocks.add(block);

  if (isFullySymmetric(block.matrix)) {
    // полностью симметричная фигура → не добавляем повороты
    return;
  }

  final horizontal = isSymmetricHorizontal(block.matrix);
  final vertical = isSymmetricVertical(block.matrix);

  if (horizontal || vertical) {
    // один поворот
    defBlocks.add(block.copyWith()..rotate());
    return;
  }

  // полностью несимметричная → все 3 поворота
  defBlocks.add(block.copyWith()..rotate());
  defBlocks.add(block.copyWith()
    ..rotate()
    ..rotate());
  defBlocks.add(block.copyWith()
    ..rotate()
    ..rotate()
    ..rotate());
}

void deleteBlockInDef(Block block) {
  defBlocks.removeWhere((e) => e.name == block.name);
}

void clearDef() {
  defBlocks.clear();
}

final defBlocks = [];

// Список оригинальных блоков для отображения на экране настроек
final List<Block> mainBlocks = [
  OBlock(),
  IBlock(),
  TBlock(),
  LBlock(),
  JBlock(),
  SBlock(),
  ZBlock(),
  NBlock(),
];

bool isSymmetricHorizontal(List<List<int>> matrix) {
  for (int i = 0; i < 4; i++) {
    for (int j = 0; j < 2; j++) {
      if (matrix[i][j] != matrix[i][3 - j]) return false;
    }
  }
  return true;
}

bool isSymmetricVertical(List<List<int>> matrix) {
  for (int i = 0; i < 2; i++) {
    for (int j = 0; j < 4; j++) {
      if (matrix[i][j] != matrix[3 - i][j]) return false;
    }
  }
  return true;
}

bool isFullySymmetric(List<List<int>> matrix) {
  return isSymmetricHorizontal(matrix) && isSymmetricVertical(matrix);
}
