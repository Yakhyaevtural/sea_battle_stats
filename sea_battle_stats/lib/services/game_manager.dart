import 'dart:math';
import '../models/game_board.dart';
import '../models/cell.dart';
import '../models/game_stats.dart';
import '../services/ship_placer.dart';
import '../services/stats_writer.dart';
import '../utils/constants.dart';

class GameManager {
  final GameBoard playerBoard;
  final GameBoard computerBoard;
  int playerScore = 0;
  int computerScore = 0;
  final GameStats stats = GameStats();
  
  GameManager()
      : playerBoard = GameBoard(GameConstants.boardSize),
        computerBoard = GameBoard(GameConstants.boardSize) {
    _initializeGame();
    stats.playerShipsRemaining = playerBoard.ships.length;
    stats.computerShipsRemaining = computerBoard.ships.length;
  }
  
  void _initializeGame() {
    ShipPlacer.placeShipsRandomly(playerBoard);
    ShipPlacer.placeShipsRandomly(computerBoard);
  }
  
  String playerShoot(int x, int y) {
    if (!computerBoard.isValidCoordinate(x, y)) {
      return 'invalid';
    }
    
    final cell = computerBoard.getCell(x, y);
    
    if (cell.isRevealed) {
      return 'already_shot';
    }
    
    cell.isRevealed = true;
    stats.totalShots++;
    
    if (cell.hasShip) {
      playerScore++;
      stats.playerHits++;
      
      final hitShip = computerBoard.ships.firstWhere((ship) => ship.occupiesCell(x, y));
      if (hitShip.isSunk) {
        stats.computerShipsSunk++;
        stats.computerShipsRemaining--;
        print('✅ Потоплен корабль размером ${hitShip.size}!');
      }
      
      return 'hit';
    } else {
      stats.playerMisses++;
      return 'miss';
    }
  }
  
  void computerShoot() {
    final random = Random();
    int x, y;
    
    do {
      x = random.nextInt(GameConstants.boardSize);
      y = random.nextInt(GameConstants.boardSize);
    } while (playerBoard.getCell(x, y).isRevealed);
    
    final cell = playerBoard.getCell(x, y);
    cell.isRevealed = true;
    stats.totalShots++;
    
    if (cell.hasShip) {
      computerScore++;
      stats.computerHits++;
      
      final hitShip = playerBoard.ships.firstWhere((ship) => ship.occupiesCell(x, y));
      if (hitShip.isSunk) {
        stats.playerShipsSunk++;
        stats.playerShipsRemaining--;
      }
    } else {
      stats.computerMisses++;
    }
  }
  
  bool isGameOver() {
    return playerBoard.allShipsSunk() || computerBoard.allShipsSunk();
  }
  
  void displayGameState() {
    print('\n=== ВАШЕ ПОЛЕ ===');
    playerBoard.display();
    print('\n=== ПОЛЕ КОМПЬЮТЕРА ===');
    computerBoard.display();
    print('\nСчет: Игрок $playerScore - $computerScore Компьютер');
  }
  
  String getWinner() {
    if (playerBoard.allShipsSunk()) return 'Компьютер';
    if (computerBoard.allShipsSunk()) return 'Игрок';
    return 'Игра еще не окончена';
  }
  
  void endGame() {
    stats.winner = getWinner();
    stats.playerShipsRemaining = playerBoard.ships.where((ship) => !ship.isSunk).length;
    stats.computerShipsRemaining = computerBoard.ships.where((ship) => !ship.isSunk).length;
    
    StatsWriter.saveStatsToFile(stats);
    
    print('\n' + stats.getStatsString());
  }
}