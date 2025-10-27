import 'package:flutter/material.dart';

// ignore: must_be_immutable
class Square extends StatelessWidget {
  final String playerChar;
  final int index;
  void Function(int index)? updateBoard;

  Square({
    super.key,
    required this.playerChar,
    required this.index,
    required this.updateBoard,
  });

  @override
  Widget build(BuildContext context) {
    const color = Color.fromRGBO(117, 97, 209, 1);
    const bgColor = Color.fromRGBO(23, 7, 83, 1);
    return GestureDetector(
      onTap: () => updateBoard!(index),
      child: Container(
        decoration: const BoxDecoration(
          color: color,
          // shape: BoxShape.circle,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            LayoutBuilder(builder: (context, constraints) {
              double fontSize = constraints.biggest.width /
                  2; // Ajustar el tamaño del texto según el ancho del contenedor
              return Stack(
                alignment: Alignment.center,
                children: [
                  Container(
                    decoration: BoxDecoration(
                      color: bgColor,
                      borderRadius: BorderRadius.circular(fontSize),
                      // shape: BoxShape.circle,
                    ),
                    width: constraints.biggest.width / 1.5,
                    height: constraints.biggest.width / 1.5,
                  ),
                  Text(
                    playerChar,
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: fontSize),
                  ),
                ],
              );
            })
          ],
        ),
      ),
    );
  }
}
