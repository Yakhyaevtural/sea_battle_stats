import 'dart:io';
import 'services/game_manager.dart';

void main() {
  print('=== МОРСКОЙ БОЙ ===');
  
  final game = GameManager();
  
  while (!game.isGameOver()) {
    game.displayGameState();
    
    // Ход игрока
    bool validShot = false;
    while (!validShot) {
      print('\nВаш ход! Введите координаты (например, A1):');
      final input = stdin.readLineSync()?.toUpperCase() ?? '';
      
      if (input.length >= 2) {
        try {
          final letter = input[0];
          final number = input.substring(1);
          
          if (letter.codeUnitAt(0) < 65 || letter.codeUnitAt(0) > 72) {
            print('Буква должна быть от A до H!');
            continue;
          }
          
          final x = int.parse(number) - 1;
          final y = letter.codeUnitAt(0) - 65;
          
          final result = game.playerShoot(x, y);
          
          if (result == 'invalid') {
            print('Неверные координаты! Используйте от A1 до H8');
          } else if (result == 'already_shot') {
            print('Вы уже стреляли сюда! Попробуйте другие координаты.');
          } else if (result == 'hit') {
            print('✅ Попадание!');
            validShot = true;
          } else if (result == 'miss') {
            print('💧 Промах!');
            validShot = true;
          }
        } catch (e) {
          print('Неверный формат! Используйте букву и цифру (например, A1)');
        }
      } else {
        print('Неверный ввод! Пример: A1');
      }
    }
    
    if (game.isGameOver()) break;
    
    print('\nХод компьютера...');
    game.computerShoot();
  }
  
  // Конец игры
  print('\n=== ИГРА ОКОНЧЕНA ===');
  game.displayGameState();
  print('\n🎉 Победитель: ${game.getWinner()}!');
  print('Финальный счет: Игрок ${game.playerScore} - ${game.computerScore} Компьютер');
  
  // Отладочная информация
  print('\n=== ОТЛАДКА ===');
  print('Вызываем game.endGame()...');
  
  // Сохраняем статистику
  try {
    game.endGame();
    print('game.endGame() выполнен успешно');
  } catch (e) {
    print('Ошибка в game.endGame(): $e');
  }
  
  print('Проверяем папку game_stats...');
  final statsDir = Directory('game_stats');
  if (statsDir.existsSync()) {
    print('Папка game_stats существует');
    final files = statsDir.listSync();
    print('Файлов в папке: ${files.length}');
    for (final file in files) {
      print('Файл: ${file.path}');
    }
  } else {
    print('Папка game_stats НЕ существует');
  }
}