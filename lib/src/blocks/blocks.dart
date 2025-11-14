// blocks.dart
import 'dart:math';
import 'dart:ui';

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
  defBlocks.add(block);
  defBlocks.add(block..rotate());
  defBlocks.add(block
    ..rotate()
    ..rotate());
  defBlocks.add(block
    ..rotate()
    ..rotate()
    ..rotate());
  // }
  print(defBlocks.length);
}

void deleteBlockInDef(Block block) {
  defBlocks.removeWhere((e) => e.name == block.name);
  print(defBlocks.length);
}

void clearDef() {
  defBlocks.clear();
}

final defBlocks = [];
