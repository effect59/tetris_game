import 'package:flutter/material.dart';
import 'package:tetris/main.dart';
import 'package:tetris/src/blocks/blocks.dart';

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

class MainMenuScreen extends StatefulWidget {
  const MainMenuScreen({super.key});

  @override
  State<MainMenuScreen> createState() => _MainMenuScreenState();
}

class _MainMenuScreenState extends State<MainMenuScreen> {
  int? selectedLevel;
  IBlock iBlockObj = IBlock();
  OBlock oBlockObj = OBlock();
  TBlock tBlockObj = TBlock();
  LBlock lBlockObj = LBlock();
  JBlock jBlockObj = JBlock();
  SBlock sBlockObj = SBlock();
  ZBlock zBlockObj = ZBlock();
  NBlock nBlockObj = NBlock();

  bool iBlock = false;
  bool oBlock = false;
  bool tBlock = false;
  bool lBlock = false;
  bool jBlock = false;
  bool sBlock = false;
  bool zBlock = false;
  bool nBlock = false;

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
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: selectedLevel != null && defBlocks.length >= 12
                  ? () {
                      Navigator.pushReplacementNamed(
                          context, GameRouter.gameRoute,
                          arguments: selectedLevel);
                    }
                  : null,
              child: Text('Начать игру'),
            ),
            const SizedBox(
              height: 10,
            ),
            DropdownMenu(
              label: const Text('Выберите уровень'),
              onSelected: (int? level) {
                setState(() {
                  selectedLevel = level;
                });
              },
              dropdownMenuEntries: [
                DropdownMenuEntry(value: 1, label: 'Уровень 1'),
                DropdownMenuEntry(value: 2, label: 'Уровень 2'),
                DropdownMenuEntry(value: 3, label: 'Уровень 3'),
              ],
            ),
            buildBlockSelector(
                'IBlock',
                iBlockObj,
                (newColor) {
                  setState(() {
                    iBlockObj = IBlock(color: newColor);
                  });
                },
                iBlock,
                (checked) {
                  setState(() {
                    iBlock = checked!;
                    iBlock
                        ? addBlockInDef(iBlockObj)
                        : deleteBlockInDef(iBlockObj);
                  });
                }),
            buildBlockSelector(
                'OBlock',
                oBlockObj,
                (newColor) {
                  setState(() {
                    oBlockObj = OBlock(color: newColor);
                  });
                },
                oBlock,
                (checked) {
                  setState(() {
                    oBlock = checked!;
                    oBlock
                        ? addBlockInDef(oBlockObj)
                        : deleteBlockInDef(oBlockObj);
                  });
                }),
            buildBlockSelector(
                'TBlock',
                tBlockObj,
                (newColor) {
                  setState(() {
                    tBlockObj = TBlock(color: newColor);
                  });
                },
                tBlock,
                (checked) {
                  setState(() {
                    tBlock = checked!;
                    tBlock
                        ? addBlockInDef(tBlockObj)
                        : deleteBlockInDef(tBlockObj);
                  });
                }),
            buildBlockSelector(
                'LBlock',
                lBlockObj,
                (newColor) {
                  setState(() {
                    lBlockObj = LBlock(color: newColor);
                  });
                },
                lBlock,
                (checked) {
                  setState(() {
                    lBlock = checked!;
                    lBlock
                        ? addBlockInDef(lBlockObj)
                        : deleteBlockInDef(lBlockObj);
                  });
                }),
            buildBlockSelector(
                'JBlock',
                jBlockObj,
                (newColor) {
                  setState(() {
                    jBlockObj = JBlock(color: newColor);
                  });
                },
                jBlock,
                (checked) {
                  setState(() {
                    jBlock = checked!;
                    jBlock
                        ? addBlockInDef(jBlockObj)
                        : deleteBlockInDef(jBlockObj);
                  });
                }),
            buildBlockSelector(
                'SBlock',
                sBlockObj,
                (newColor) {
                  setState(() {
                    sBlockObj = SBlock(color: newColor);
                  });
                },
                sBlock,
                (checked) {
                  setState(() {
                    sBlock = checked!;
                    sBlock
                        ? addBlockInDef(sBlockObj)
                        : deleteBlockInDef(sBlockObj);
                  });
                }),
            buildBlockSelector(
                'ZBlock',
                zBlockObj,
                (newColor) {
                  setState(() {
                    zBlockObj = ZBlock(color: newColor);
                  });
                },
                zBlock,
                (checked) {
                  setState(() {
                    zBlock = checked!;
                    zBlock
                        ? addBlockInDef(zBlockObj)
                        : deleteBlockInDef(zBlockObj);
                  });
                }),
            buildBlockSelector(
                'NBlock',
                nBlockObj,
                (newColor) {
                  setState(() {
                    nBlockObj = NBlock(color: newColor);
                  });
                },
                nBlock,
                (checked) {
                  setState(() {
                    nBlock = checked!;
                    nBlock
                        ? addBlockInDef(nBlockObj)
                        : deleteBlockInDef(nBlockObj);
                  });
                }),
          ],
        ),
      ),
    );
  }
}
