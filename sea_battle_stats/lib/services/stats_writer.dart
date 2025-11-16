import 'dart:io';
import '../models/game_stats.dart';

class StatsWriter {
  static final String statsDirectory = 'game_stats';
  
  static void saveStatsToFile(GameStats stats) {
    final directory = Directory(statsDirectory);
    if (!directory.existsSync()) {
      directory.createSync();
    }
    
    final timestamp = DateTime.now().millisecondsSinceEpoch;
    final file = File('$statsDirectory/game_stats_$timestamp.txt');
    
    file.writeAsStringSync(stats.getStatsString());
    
    print('Статистика сохранена в файл: ${file.path}');
  }
}