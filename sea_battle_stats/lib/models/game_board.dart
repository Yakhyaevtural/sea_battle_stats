import 'cell.dart';
import 'ship.dart';
import '../utils/constants.dart';

class GameBoard {
  final int size;
  final List<List<Cell>> grid;
  final List<Ship> ships;
  
  GameBoard(this.size)
      : grid = List.generate(size, (x) => List.generate(size, (y) => Cell(x, y))),
        ships = [];
  
  Cell getCell(int x, int y) => grid[x][y];
  
  bool isValidCoordinate(int x, int y) {
    return x >= 0 && x < size && y >= 0 && y < size;
  }
  
  bool isCellAvailable(int x, int y) {
    if (!isValidCoordinate(x, y)) return false;
    
    for (int dx = -1; dx <= 1; dx++) {
      for (int dy = -1; dy <= 1; dy++) {
        final nx = x + dx;
        final ny = y + dy;
        if (isValidCoordinate(nx, ny) && grid[nx][ny].hasShip) {
          return false;
        }
      }
    }
    return true;
  }
  
  void placeShip(Ship ship) {
    ships.add(ship);
    for (final cell in ship.cells) {
      grid[cell.x][cell.y].hasShip = true;
    }
  }
  
  bool allShipsSunk() => ships.every((ship) => ship.isSunk);
  
  void display() {
    print('   ${List.generate(size, (i) => String.fromCharCode(65 + i)).join(' ')}');
    for (int i = 0; i < size; i++) {
      final row = grid[i].map((cell) => cell.toString()).join(' ');
      print('${(i + 1).toString().padLeft(2)} $row');
    }
  }
  
  void displayWithShips() {
    print('   ${List.generate(size, (i) => String.fromCharCode(65 + i)).join(' ')}');
    for (int i = 0; i < size; i++) {
      final rowNumbers = <String>[];
      for (int j = 0; j < size; j++) {
        final cell = grid[i][j];
        if (cell.hasShip) {
          rowNumbers.add('S');
        } else {
          rowNumbers.add('~');
        }
      }
      print('${(i + 1).toString().padLeft(2)} ${rowNumbers.join(' ')}');
    }
  }
}