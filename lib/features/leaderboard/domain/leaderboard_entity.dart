/* base_url/5/tetris/lib/features/leaderboard/domain/
   leaderboard_entity.dart */
import 'package:flutter/foundation.dart';
import 'package:tetris/app/equals_mixin.dart';

@immutable
class LeaderboardEntity with EqualsMixin {
  /// Идентификатор пользователя
  final int id;

  /// Имя пользователя
  final String username;

  /// Лучший счет пользователя
  final int score;

  const LeaderboardEntity({
    required this.id,
    required this.username,
    required this.score,
  });

  /// Переопределяем поля для сравнения объектов
  /// Используем для сравнения объектов в EqualsMixin
  @override
  List<Object?> get fields => [id, username, score];
}
