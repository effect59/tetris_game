part of '../main.dart';

abstract final class GameRouter {
  static const String initialRoute = '/';
  static const String gameRoute = '/game';
  static const String gameOverRoute = '/game_over';
  static const String leaderboardRoute = '/leaderboard';
  static const String userRoute = '/user';
  static const String settingsRoute = '/settings';
  static const String createBlockRoute = '/create';

  static final Map<String, WidgetBuilder> _appRoutes = {
    initialRoute: (_) => const MainMenuScreen(),
    gameRoute: (_) => const GameScreen(),
    gameOverRoute: (_) => const GameOverScreen(),
    leaderboardRoute: (_) => const LeaderboardScreen(),
    userRoute: (_) => const UserScreen(),
    settingsRoute: (_) => const SettingsScreen(),
    createBlockRoute: (_) => const CreateBlockScreen(),
  };
}
