class GameStats {
  int playerHits = 0;
  int playerMisses = 0;
  int computerHits = 0;
  int computerMisses = 0;
  int playerShipsSunk = 0;
  int computerShipsSunk = 0;
  int playerShipsRemaining = 0;
  int computerShipsRemaining = 0;
  int totalShots = 0;
  DateTime gameStartTime = DateTime.now();
  String winner = '';
  
  Duration get gameDuration => DateTime.now().difference(gameStartTime);
  
  String getStatsString() {
    return '''
=== СТАТИСТИКА ИГРЫ ===
Победитель: $winner
Длительность игры: ${gameDuration.inMinutes} мин. ${gameDuration.inSeconds % 60} сек.

=== СТАТИСТИКА ИГРОКА ===
Попаданий: $playerHits
Промахов: $playerMisses
Уничтожено кораблей противника: $computerShipsSunk
Осталось кораблей: $playerShipsRemaining

=== СТАТИСТИКА КОМПЬЮТЕРА ===
Попаданий: $computerHits
Промахов: $computerMisses
Уничтожено кораблей игрока: $playerShipsSunk
Осталось кораблей: $computerShipsRemaining

ОБЩАЯ СТАТИСТИКА:
Всего выстрелов: $totalShots
Общее количество попаданий: ${playerHits + computerHits}
Общее количество промахов: ${playerMisses + computerMisses}
''';
  }
}