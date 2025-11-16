class GameConstants {
  static const int boardSize = 8;
  static const List<int> shipSizes = [3, 2, 2, 1, 1];
  static const String waterHidden = '~';
  static const String waterMiss = 'O';
  static const String shipHit = 'X';
  static const String shipVisible = 'S';
  
  static const int maxPlacementAttempts = 500;
  
  static const String welcomeMessage = '=== МОРСКОЙ БОЙ ===';
  static const String inputPrompt = 'Ваш ход! Введите координаты (например, A1):';
  static const String hitMessage = '✅ Попадание!';
  static const String missMessage = '💧 Промах!';
  static const String invalidCoordinates = 'Неверные координаты!';
  static const String alreadyShot = 'Вы уже стреляли сюда!';
  static const String invalidFormat = 'Неверный формат! Используйте букву и цифру (например, A1)';
  static const String computerTurn = 'Ход компьютера...';
  static const String gameOver = '=== ИГРА ОКОНЧЕНА ===';
  static const String winner = '🎉 Победитель:';
  static const String finalScore = 'Финальный счет:';
  
  static int get minLetterCode => 65;
  static int get maxLetterCode => 72;
  static int get minNumber => 1;
  static int get maxNumber => 8;
}