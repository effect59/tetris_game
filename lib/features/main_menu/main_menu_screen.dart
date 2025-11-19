import 'package:flutter/material.dart';
import 'package:tetris/main.dart';

class MainMenuScreen extends StatelessWidget {
  const MainMenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            ElevatedButton(
              onPressed: () {
                Navigator.pushReplacementNamed(context, GameRouter.userRoute);
              },
              child: Text('Начать игру'),
            ),
            const SizedBox(
              height: 16,
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pushNamed(context, GameRouter.leaderboardRoute);
              },
              child: Text('Лучшие результаты'),
            ),
          ],
        ),
      ),
    );
  }
}
