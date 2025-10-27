# Connect 4

This is a simple two-player game built with Flutter. The goal is to connect four pieces of your color in a row before your opponent does.

This project was developed in April, 2024 as a personal Flutter practice project.

---

## Screenshots

| Game Screen | Winner Screen |
|--------------|---------------|
| ![Game Screen](images/game_screen.png) | ![Winner Screen](images/win_screen.png) |

---

## How it works

After every move:
- The app checks if the move created a sequence of four pieces from the same player (horizontal, vertical, or diagonal).
- If so, a winner is declared.
- If the board is full and there is no winner, the game ends in a draw.
- The board can be reset at any time to start a new round.

The core logic for checking moves and winners is defined in `lib/logic/board.dart`.  
It verifies if a space below is empty, checks all possible directions for a four-in-a-row, and determines if the game is over.

---

## Features

- Simple Flutter interface.
- Two-player turn-based gameplay.
- Displays an animation when a player wins.
- Option to reset and start a new game.
- Works on Android, iOS, and web.

---

## App logo

![App Logo](assets/icon/icon.png)