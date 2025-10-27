enum Turn {
  X,
  O,
}

const width = 7;
const height = 6;
const squares = width * height;
const winningConnection = 4;

String getChar(Turn player) {
  return player == Turn.X ? '🔴' : '🟡';
}

enum GameState {
  winnerX,
  winnerO,
  draw,
  inProgress,
}
