import 'cell.dart';

class Ship {
  final int size;
  final List<Cell> cells;
  
  bool get isSunk => cells.every((cell) => cell.isRevealed);
  
  Ship(this.size, this.cells);
  
  bool occupiesCell(int x, int y) {
    return cells.any((cell) => cell.x == x && cell.y == y);
  }
}