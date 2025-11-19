// base_url/5/tetris/lib/features/game/tetris_game.dart
import 'package:flutter/material.dart';
import 'package:tetris/app/context_ext.dart';
import 'package:tetris/features/game/game_scores.dart';
import 'package:tetris/main.dart';

import '../user/domain/state/user_state.dart';

///  Экран окончания игры
class GameOverScreen extends StatelessWidget {
  const GameOverScreen({super.key});

  @override
  Widget build(BuildContext context) {
    //final args = ModalRoute.of(context)?.settings.arguments; - удаляем
    //final scores = int.tryParse(args.toString()) ?? 0; - удаляем

    return Scaffold(

        /// Слушатель состояния кубита пользователя
        /// и отображение соответствующего виджета
        /// в зависимости от состояния
        body: Center(
      child: ValueListenableBuilder(
        builder: (context, state, child) {
          return switch (state) {
            UserLoadingState() => CircularProgressIndicator(),
            UserSuccessState() => GameScores(
                score: state.userEntity.score,
                onRestart: () {
                  Navigator.pushReplacementNamed(
                      context, GameRouter.initialRoute);
                }),
            _ => SizedBox.shrink(),
          };
        },
        valueListenable: context.di.userCubit.stateNotifier,
      ),
    ));
  }
}
