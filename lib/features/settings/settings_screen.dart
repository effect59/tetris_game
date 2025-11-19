import 'package:flutter/material.dart';
import 'package:tetris/main.dart';
import 'package:tetris/features/game/src/blocks/blocks.dart';
import 'package:tetris/features/game/src/blocks/block_setting.dart';

class _BlockPainter extends CustomPainter {
  final List<List<int>> matrix;
  final double block;
  final Color color;

  _BlockPainter(this.matrix, this.block, this.color);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = color;
    for (int i = 0; i < matrix.length; i++) {
      for (int j = 0; j < matrix[i].length; j++) {
        if (matrix[i][j] != 0) {
          canvas.drawRect(
            Rect.fromLTWH(j * block, i * block, block, block),
            paint,
          );
        }
      }
    }
  }

  @override
  bool shouldRepaint(_) => true;
}

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  // int? selectedLevel;
  IBlock iBlockObj = IBlock();
  OBlock oBlockObj = OBlock();
  TBlock tBlockObj = TBlock();
  LBlock lBlockObj = LBlock();
  JBlock jBlockObj = JBlock();
  SBlock sBlockObj = SBlock();
  ZBlock zBlockObj = ZBlock();
  NBlock nBlockObj = NBlock();

  Widget buildBlockSelector(
    String name,
    Block block,
    Function(Color) onColorChanged,
    bool isChecked,
    Function(bool?) onCheckedChanged,
  ) {
    return ListTile(
      title: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(name),
          const SizedBox(
            width: 50,
          ),
          CustomPaint(
            painter: _BlockPainter(block.matrix, 10, block.color),
            size: const Size(
              100,
              30,
            ),
          ),
          DropdownButton<Color>(
            value: block.color,
            onChanged: (Color? newColor) => onColorChanged(newColor!),
            items: [
              DropdownMenuItem(
                value: Colors.red,
                child: Text('Красный'),
              ),
              DropdownMenuItem(
                value: Colors.green,
                child: Text('Зеленый'),
              ),
              DropdownMenuItem(
                value: Colors.blue,
                child: Text('Синий'),
              ),
            ],
          ),
          Checkbox(
            value: isChecked,
            onChanged: onCheckedChanged,
          ),
        ],
      ),
    );
  }

  @override
  void initState() {
    super.initState();

    clearDef();

    for (var block in mainBlocks) {
      if (blockEnabled[block.name] ?? true) {
        addBlockInDef(block);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Настройки'),
        leading: getSelectedBlocksCount() >= 3
            ? IconButton(
                onPressed: () {
                  getSelectedBlocksCount() >= 3
                      ? Navigator.pushReplacementNamed(
                          context, GameRouter.userRoute)
                      : null;
                },
                icon: Icon(Icons.arrow_back),
              )
            : null,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: getSelectedBlocksCount() >= 3
                  ? () {
                      Navigator.pushReplacementNamed(
                        context,
                        GameRouter.gameRoute,
                      );
                    }
                  : null,
              child: Text('Начать игру'),
            ),
            const SizedBox(
              height: 10,
            ),
            DropdownMenu(
              label: Text('Уровень $level'),
              onSelected: (int? levelChoose) {
                setState(() {
                  level = levelChoose!;
                });
              },
              dropdownMenuEntries: [
                DropdownMenuEntry(value: 1, label: 'Уровень 1'),
                DropdownMenuEntry(value: 2, label: 'Уровень 2'),
                DropdownMenuEntry(value: 3, label: 'Уровень 3'),
              ],
            ),
            Expanded(
              child: ListView.builder(
                itemCount: mainBlocks.length,
                itemBuilder: (context, index) {
                  final block = mainBlocks[index];

                  final isChecked = blockEnabled[block.name] ?? true;

                  return buildBlockSelector(
                    block.name,
                    block,
                    (newColor) {
                      setState(() {
                        blockColors[block.name] = newColor;
                        block.color = newColor;
                      });
                    },
                    isChecked,
                    (checked) {
                      setState(() {
                        blockEnabled[block.name] = checked!;
                        if (checked) {
                          addBlockInDef(block);
                        } else {
                          deleteBlockInDef(block);
                        }
                      });
                    },
                  );
                },
              ),
            ),
            ElevatedButton(
              onPressed: () async {
                final result = await Navigator.pushNamed(
                  context,
                  GameRouter.createBlockRoute,
                );

// здесь result — это Block
                if (result != null && result is Block) {
                  addBlockInDef(result);
                  setState(() {});
                }
              },
              child: Text('Добавить фигуру'),
            )
          ],
        ),
      ),
    );
  }
}
