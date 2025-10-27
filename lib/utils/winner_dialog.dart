import 'package:flutter/material.dart';

class WinnerDialog extends StatelessWidget {
  final String winner;
  final void Function() resetGame;

  const WinnerDialog(
      {super.key, required this.winner, required this.resetGame});

  @override
  Widget build(BuildContext context) {
    String winnerText = winner == '' ? 'Empate' : 'Ganó \n$winner';

    return AlertDialog(
      title: Text(
        winnerText,
        textAlign: TextAlign.center,
      ),
      shape: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16.0),
        borderSide: BorderSide.none,
      ),
      actions: [
        Center(
          child: ElevatedButton(
            onPressed: () {
              resetGame();
              Navigator.of(context).pop();
            },
            child: const Text('Empezar de nuevo'),
          ),
        )
      ],
    );
  }
}
