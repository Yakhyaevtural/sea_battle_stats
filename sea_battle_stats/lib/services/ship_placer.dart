import 'dart:math';
import '../models/game_board.dart';
import '../models/ship.dart';
import '../models/cell.dart';
import '../utils/constants.dart';

class ShipPlacer {
  static void placeShipsRandomly(GameBoard board) {
    final random = Random();
    
    for (final shipSize in GameConstants.shipSizes) {
      bool placed = false;
      int attempts = 0;
      
      while (!placed && attempts < 500) {
        attempts++;
        final isHorizontal = random.nextBool();
        final startX = random.nextInt(GameConstants.boardSize);
        final startY = random.nextInt(GameConstants.boardSize);
        
        if (_canPlaceShip(board, shipSize, startX, startY, isHorizontal)) {
          final shipCells = _createShipCells(board, shipSize, startX, startY, isHorizontal);
          final ship = Ship(shipSize, shipCells);
          board.placeShip(ship);
          placed = true;
        }
      }
    }
  }
  
  static bool _canPlaceShip(GameBoard board, int size, int startX, int startY, bool isHorizontal) {
    for (int i = 0; i < size; i++) {
      final x = isHorizontal ? startX + i : startX;
      final y = isHorizontal ? startY : startY + i;
      
      if (!board.isValidCoordinate(x, y) || !board.isCellAvailable(x, y)) {
        return false;
      }
    }
    return true;
  }
  
  static List<Cell> _createShipCells(GameBoard board, int size, int startX, int startY, bool isHorizontal) {
    final cells = <Cell>[];
    for (int i = 0; i < size; i++) {
      final x = isHorizontal ? startX + i : startX;
      final y = isHorizontal ? startY : startY + i;
      cells.add(board.getCell(x, y));
    }
    return cells;
  }
}