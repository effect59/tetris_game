// base_url/5/tetris/lib/features/user/domain/i_user_repository.dart
import 'user_entity.dart';

/// Интерфейс репозитория пользователя
abstract interface class IUserRepository {
  /// Создание пользователя. Если пользователь с таким
  /// именем уже существует, то возвращается существующий пользователь
  Future<UserEntity> createUser(String username);

  // Установка счета пользователя,
  Future<UserEntity> setScores(String username, int scores);
}
