class Cell {
  final int x;
  final int y;
  bool hasShip;
  bool isRevealed;
  
  bool get isHit => hasShip && isRevealed;
  
  Cell(this.x, this.y, {this.hasShip = false, this.isRevealed = false});
  
  @override
  String toString() {
    if (!isRevealed) return '~';
    if (isHit) return 'X';
    return 'O';
  }
}