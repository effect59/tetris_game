// base_url/3/tetris/lib/src/game_scores.dart
import 'package:flutter/material.dart';
import 'package:tetris/src/blocks/blocks.dart';

// Виджет для отображения количества набранных очков
// и кнопки для перезапуска игры после завершения игры
class GameScores extends StatelessWidget {
  // Количество очков
  final int score;
  // Обработчик события перезапуска игры
  final VoidCallback onRestart;

  const GameScores({
    super.key,
    required this.score,
    required this.onRestart,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Заработанные очки: $score',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                onRestart();
                clearDef();
              },
              child: Text('В главное меню'),
            ),
          ],
        ),
      ),
    );
  }
}
