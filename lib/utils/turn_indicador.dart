import 'package:flutter/material.dart';
import 'package:connect4/constants.dart';

class TurnIndicador extends StatelessWidget {
  final Turn currentPlayer;
  const TurnIndicador({super.key, required this.currentPlayer});

  @override
  Widget build(BuildContext context) {
    const double squareSize = 60;
    const color = Color.fromRGBO(117, 97, 209, 1);

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          width: squareSize,
          height: squareSize,
          decoration: BoxDecoration(
            color: currentPlayer == Turn.X ? color : Colors.transparent,
            borderRadius: BorderRadius.circular(16.0),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              LayoutBuilder(
                builder: (context, constraints) {
                  double fontSize = constraints.biggest.width /
                      2; // Ajustar el tamaño del texto según el ancho del contenedor
                  return Text(
                    getChar(Turn.X),
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: fontSize),
                  );
                },
              )
            ],
          ),
        ),
        Container(
          width: squareSize,
          height: squareSize,
          decoration: BoxDecoration(
            color: currentPlayer == Turn.O ? color : Colors.transparent,
            borderRadius: BorderRadius.circular(16.0),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              LayoutBuilder(
                builder: (context, constraints) {
                  double fontSize = constraints.biggest.width /
                      2; // Ajustar el tamaño del texto según el ancho del contenedor
                  return Text(
                    getChar(Turn.O),
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: fontSize),
                  );
                },
              )
            ],
          ),
        ),
      ],
    );
  }
}
