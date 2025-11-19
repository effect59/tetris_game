/* base_url/5/tetris/lib/features/user/presentation/components/ 
   user_created.dart */
import 'package:flutter/material.dart';
import 'package:tetris/app/context_ext.dart';
import 'package:tetris/features/game/src/blocks/block_setting.dart';
import 'package:tetris/features/game/src/blocks/blocks.dart';
import 'package:tetris/main.dart';

import '../../domain/user_entity.dart';

/// Компонент для отображения данных пользователя
/// при успешном создании
/// [userEntity] - сущность пользователя
class UserCreated extends StatefulWidget {
  const UserCreated({
    super.key,
    required this.userEntity,
  });

  final UserEntity userEntity;

  @override
  State<UserCreated> createState() => _UserCreatedState();
}

class _UserCreatedState extends State<UserCreated> {
  IBlock iBlockObj = IBlock();
  OBlock oBlockObj = OBlock();
  TBlock tBlockObj = TBlock();
  LBlock lBlockObj = LBlock();
  JBlock jBlockObj = JBlock();
  SBlock sBlockObj = SBlock();
  ZBlock zBlockObj = ZBlock();
  NBlock nBlockObj = NBlock();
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
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text('Добро пожаловать, ${widget.userEntity.username}!'),
        SizedBox(height: 16),
        Text('Ваш лучший результат: ${widget.userEntity.score}'),
        SizedBox(height: 16),
        Text('Выбранный уровень сложности: $level'),
        SizedBox(height: 16),
        Text('Количество выбранных блоков: ${getSelectedBlocksCount()}'),
        SizedBox(height: 16),
        ElevatedButton(
          onPressed: () {
            // Переход на экран игры
            // при нажатии на кнопку "Начать игру"

            Navigator.pushReplacementNamed(
              context,
              GameRouter.gameRoute,
            );
          },
          child: Text('Начать игру'),
        ),
        SizedBox(height: 16),
        ElevatedButton(
          onPressed: () {
            Navigator.pushReplacementNamed(
              context,
              GameRouter.settingsRoute,
            );
          },
          child: Text('Настройки'),
        ),
        SizedBox(height: 16),
        ElevatedButton(
          onPressed: () {
            // Выход из аккаунта
            context.di.userCubit.signOut();
          },
          child: Text('Выйти из аккаунта'),
        ),
      ],
    );
  }
}
