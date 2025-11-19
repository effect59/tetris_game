import 'package:flutter/material.dart';

Map<String, bool> blockEnabled = {
  'IBlock': true,
  'OBlock': true,
  'TBlock': true,
  'LBlock': true,
  'JBlock': true,
  'SBlock': true,
  'ZBlock': true,
  'NBlock': false,
};

Map<String, Color> blockColors = {
  'IBlock': Colors.red,
  'OBlock': Colors.red,
  'TBlock': Colors.red,
  'LBlock': Colors.red,
  'JBlock': Colors.red,
  'SBlock': Colors.red,
  'ZBlock': Colors.red,
  'NBlock': Colors.red,
};

int level = 1;

int getSelectedBlocksCount() {
  return blockEnabled.values.where((flag) => flag).length;
}
