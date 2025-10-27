import 'package:connect4/constants.dart';

bool checkEmptyBelow(boardToCheck, index) {
  if (index >= (height - 1) * width) {
    return false; // verificar si esta en la base
  }
  if (boardToCheck[index + width] != '') {
    return false; // verificar si tiene una ficha debajo
  }
  return true;
}

String checkWinner(boardToCheck) {
  // revisar horizontales
  for (int i = 0; i < height; i++) {
    for (int j = 0; j < width - 3; j++) {
      final int index = i * width + j;
      final String player = boardToCheck[index];
      if (player != '' &&
          player == boardToCheck[index + 1] &&
          player == boardToCheck[index + 2] &&
          player == boardToCheck[index + 3]) {
        return player; // x u o
      }
    }
  }

  // revisar verticales
  for (int i = 0; i < height - 3; i++) {
    for (int j = 0; j < width; j++) {
      final int index = i * width + j;
      final String player = boardToCheck[index];
      if (player != '' &&
          player == boardToCheck[index + width] &&
          player == boardToCheck[index + width * 2] &&
          player == boardToCheck[index + width * 3]) {
        return player; // x u o
      }
    }
  }

  // revisar diagonales
  for (int i = 0; i < height - 3; i++) {
    for (int j = 0; j < width - 3; j++) {
      final int index = i * width + j;
      final String player = boardToCheck[index];
      if (player != '' &&
          player == boardToCheck[index + (width + 1)] &&
          player == boardToCheck[index + (width + 1) * 2] &&
          player == boardToCheck[index + (width + 1) * 3]) {
        return player; // x u o
      }
    }
  }

  for (int i = 0; i < height - 3; i++) {
    for (int j = 0; j < width - 3; j++) {
      final int index = i * width + j + 3;
      final String player = boardToCheck[index];
      if (player != '' &&
          player == boardToCheck[index + (width - 1)] &&
          player == boardToCheck[index + (width - 1) * 2] &&
          player == boardToCheck[index + (width - 1) * 3]) {
        return player; // x u o
      }
    }
  }

  // si no hay ganador
  return '';
}

bool checkEndGame(newBoard) {
  // revisamos si hay un empate
  return newBoard.every((square) => square != '');
}
