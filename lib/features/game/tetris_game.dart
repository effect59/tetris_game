// base_url/2/tetris/lib/tetris_game.dart

import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:tetris/app/context_ext.dart';
import 'package:tetris/app/utils.dart';

import 'package:tetris/main.dart';

import 'src/board.dart';
import 'src/game.dart';

// Класс отрисовки игрового поля
class _GamePainter extends CustomPainter {
  // Игровое поле
  final List<List<int>> board;
  // Размер блока
  final double blockSize;
  final Color color;

  _GamePainter(this.board, this.blockSize, this.color);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint();

    for (int i = 0; i < board.length; i++) {
      for (int j = 0; j < board[i].length; j++) {
        Rect rect = Rect.fromLTWH(
          j * blockSize,
          i * blockSize,
          blockSize,
          blockSize,
        );
        switch (board[i][j]) {
          // Отрисовка пустых клеток поля
          case Board.posFree:
            paint.color = Colors.black;
          // Отрисовка блоков и заполненных клеток поля
          case Board.posFilled:
            paint.color = color;
          // Отрисовка границ поля
          case Board.posBoarder:
            paint.color = Colors.white;
        }
        canvas.drawRect(rect, paint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}

// Класс отрисовки следующей фигуры
class _NextBlockPainter extends CustomPainter {
  final List<List<int>> matrix;
  final double block;
  final Color color;

  _NextBlockPainter(this.matrix, this.block, this.color);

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

class TetrisGame extends StatefulWidget {
  const TetrisGame({super.key});

  @override
  State<TetrisGame> createState() => _TetrisGameState();
}

class _TetrisGameState extends State<TetrisGame> {
  late Game game;

  // Метод для отображения диалогового окна при завершении игры
  // Принимает параметр scores в виде строки, содержащий набранные очки
  // void _showGameOverDialog(String scores) {
  //   // Проверяем, что виджет все еще находится в дереве виджетов
  //   // Если виджет удален, прерываем выполнение метода
  //   if (!mounted) return;

  //   // Планируем показ диалога на следующий кадр отрисовки.
  //   // Это гарантирует, что диалог появится после полной
  //   // инициализации виджета
  //   WidgetsBinding.instance.addPostFrameCallback((_) {
  //     // Показываем диалоговое окно
  //     showDialog(
  //       // Передаем контекст для правильного позиционирования диалога
  //       context: context,
  //       // Запрещаем закрытие диалога при клике вне его области
  //       barrierDismissible: false,
  //       // Функция построения содержимого диалога
  //       builder: (BuildContext context) {
  //         // Возвращаем виджет AlertDialog с информацией
  //         // об окончании игры
  //         return AlertDialog(
  //           // Заголовок диалога
  //           title: const Text('Game Over'),
  //           // Текст с количеством набранных очков
  //           content: Text('Your score: $scores'),
  //           // Список кнопок действий (пока пустой)
  //           actions: [
  //             Text('Начать заново?'),
  //             FilledButton(
  //               onPressed: () async {
  //                 Navigator.of(context).pop();
  //                 await Future.delayed(Duration(milliseconds: 500));
  //                 game = Game(onGameOver: _showGameOverDialog);
  //                 _showStartDialog();
  //                 game.start(
  //                   onUpdate: () {
  //                     setState(() {});
  //                   },
  //                 );
  //               },
  //               child: Text('Да'),
  //             ),
  //             FilledButton.tonal(
  //               onPressed: () {
  //                 exit(0);
  //               },
  //               child: Text('Нет'),
  //             ),
  //           ],
  //         );
  //       },
  //     );
  //   });
  // }

  // void _showStartDialog() {
  //   WidgetsBinding.instance.addPostFrameCallback((_) {
  //     if (!mounted) return;
  //     showDialog(
  //         context: context,
  //         builder: (BuildContext context) {
  //           return AlertDialog(
  //             title: Text('Выберите уровень сложности'),
  //             content: Row(
  //               mainAxisAlignment: MainAxisAlignment.center,
  //               children: <Widget>[
  //                 ElevatedButton(
  //                     onPressed: () {
  //                       Navigator.of(context).pop();
  //                       game.level = 1;
  //                       game.isPaused = false;
  //                     },
  //                     child: Text('1')),
  //                 ElevatedButton(
  //                     onPressed: () {
  //                       Navigator.of(context).pop();
  //                       game.level = 2;
  //                       game.isPaused = false;
  //                     },
  //                     child: Text('2')),
  //                 ElevatedButton(
  //                     onPressed: () {
  //                       Navigator.of(context).pop();
  //                       game.level = 3;
  //                       game.isPaused = false;
  //                     },
  //                     child: Text('3')),
  //               ],
  //             ),
  //           );
  //         });
  //   });
  // }

  @override
  void initState() {
    super.initState();

    game = Game(onGameOver: (scores) {
      if (!mounted) return;
      Navigator.pushReplacementNamed(
        context,
        GameRouter.gameOverRoute,
        //  arguments: scores,
      );
      context.di.userCubit.setScores(
        Utils.getUsername(context),
        int.tryParse(scores.toString()) ?? 0,
      );
    });

    //  _showStartDialog();

    game.start();
  }

  @override
  Widget build(BuildContext context) {
    // final args = ModalRoute.of(context)?.settings.arguments ?? 1;
    // final level = int.tryParse(args.toString()) ?? 1;
    // game.level = level;
    return ListenableBuilder(
        listenable: game,
        builder: (context, _) {
          // if (game.isGameOver) {
          //   return Center(
          //     child: GameScores(
          //         score: game.score,
          //         onRestart: () {
          //           game.restart();
          //         }),
          //   );
          // }
          return Focus(
            autofocus: true,
            onKeyEvent: (FocusNode node, KeyEvent event) {
              if (event is KeyDownEvent || event is KeyRepeatEvent) {
                game.board.keyboardEventHandler(event.logicalKey.keyId);
                setState(() {});
                return KeyEventResult.handled;
              }
              return KeyEventResult.ignored;
            },
            child: SafeArea(
              child: Column(
                children: [
                  // Верхняя зона
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text(
                      'Играет: ${Utils.getUsername(context)}',
                      style: TextStyle(fontSize: 24),
                    ),
                  ),

                  // Средняя зона — игровое поле
                  Expanded(
                    child: Center(
                      child: LayoutBuilder(
                        builder: (context, constraints) {
                          final board = game.board.mainBoard;
                          double blockSize = min(
                            constraints.maxWidth / board[0].length,
                            constraints.maxHeight / board.length,
                          );

                          return FittedBox(
                            fit: BoxFit.contain,
                            child: CustomPaint(
                              painter: _GamePainter(
                                  board, blockSize, game.currentBlock.color),
                              size: Size(
                                board[0].length * blockSize,
                                board.length * blockSize,
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ),

                  // Нижняя зона
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        ElevatedButton(
                            onPressed: () {
                              game.isPaused = !game.isPaused;
                            },
                            child:
                                Text(game.isPaused ? 'Продолжить' : 'Пауза')),
                        Text('Score: ${game.score}'),
                        Column(
                          children: [
                            const Text('Next'),
                            const SizedBox(height: 4),
                            CustomPaint(
                              painter: _NextBlockPainter(
                                game.nextBlock.matrix,
                                20, // здесь размер можно подгонять
                                game.nextBlock.color,
                              ),
                              size: Size(
                                game.nextBlock.matrix[0].length * 20,
                                game.nextBlock.matrix.length * 20,
                              ),
                            ),
                          ],
                        ),
                        ElevatedButton(
                            onPressed: () {
                              game.gameOver();
                            },
                            child: Text('Выход')),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        });
  }
}
