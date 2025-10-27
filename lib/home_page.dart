import 'package:confetti/confetti.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:connect4/constants.dart';
import 'package:connect4/logic/board.dart';
import 'package:connect4/utils/square.dart';
import 'package:connect4/utils/turn_indicador.dart';
import 'package:connect4/utils/winner_dialog.dart';

// ignore: must_be_immutable
class HomePage extends StatefulWidget {
  final String title;
  const HomePage({super.key, required this.title});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<String> board = List.filled(squares, '');
  Turn turn = Turn.X;
  GameState gameState = GameState.inProgress;

  // confetti controller
  final confettiController = ConfettiController();

  @override
  void initState() {
    super.initState();
    _loadPrefs();
    confettiController.duration = const Duration(milliseconds: 1000);
  }

  _loadPrefs() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      board = prefs.getStringList('board') ?? List.filled(squares, '');
      turn = prefs.getString('turn') == 'Turn.O' ? Turn.O : Turn.X;
      if (prefs.getBool('isFinished') == true) {
        prefs.setBool('isFinished', false);
        resetGame();
      }
    });
  }

  void resetGame() {
    setState(() {
      board = List.filled(squares, '');
      turn = Turn.X;
      gameState = GameState.inProgress;
    });
  }

  void updateBoard(int index) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();

    // no acualizamos esta posicion si ya tiene algo
    if (board[index] != '' || gameState != GameState.inProgress) {
      return;
    }

    // no actualizamos esta posicion si no tiene nada debajo
    if (checkEmptyBelow(board, index)) {
      return;
    }

    // actualizar el tablero
    setState(() {
      board[index] = getChar(turn);
      prefs.setStringList('board', board);
    });

    // cambiar el turno
    setState(() {
      turn = turn == Turn.X ? Turn.O : Turn.X;
      prefs.setString('turn', turn.toString());
    });

    // revisar si hay ganador
    final String newWinner = checkWinner(board);

    if (newWinner != '') {
      // CONFETTI!!!
      confettiController.play();
      setState(() {
        gameState = newWinner == getChar(Turn.X)
            ? GameState.winnerX
            : GameState.winnerO;
        prefs.setBool('isFinished', true);
      });
      _openAnimatedDialog(context, newWinner, resetGame);
    } else if (checkEndGame(board)) {
      setState(() {
        gameState = GameState.draw;
        prefs.setBool('isFinished', true);
      });
      _openAnimatedDialog(context, newWinner, resetGame);
    }
  }

  void _openAnimatedDialog(context, winner, resetGame) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return WinnerDialog(winner: winner, resetGame: resetGame);
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return OrientationBuilder(builder: (context, orientation) {
      final isPortrait = orientation == Orientation.portrait;
      return Stack(alignment: Alignment.topCenter, children: [
        Scaffold(
          backgroundColor: const Color.fromRGBO(23, 7, 83, 1),
          appBar: AppBar(
            toolbarHeight: isPortrait ? 60.0 : 0.0,
            title: Text(
              widget.title,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            backgroundColor: const Color.fromRGBO(23, 7, 83, 1),
            centerTitle: true,
          ),
          body: isPortrait
              // Portrait Layout
              ? Padding(
                  padding: const EdgeInsets.only(bottom: 60.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      ElevatedButton(
                        onPressed: resetGame,
                        child: const Text('Resetear juego'),
                      ),
                      Expanded(
                        child: Center(
                          child: LayoutBuilder(
                            builder: (context, constraints) {
                              // Calcula el tamaño del widget
                              final maxWidth = constraints.biggest.width;
                              final maxHeight = constraints.biggest.height;
                              const padding = 8.0;
                              double size = maxWidth > maxHeight
                                  ? maxHeight - padding * 2
                                  : maxWidth;
                              return Padding(
                                padding: const EdgeInsets.all(padding),
                                child: Container(
                                  width: size,
                                  height: size,
                                  decoration: BoxDecoration(
                                    color:
                                        const Color.fromRGBO(117, 97, 209, 1),
                                    borderRadius: BorderRadius.circular(16.0),
                                  ),
                                  child: Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: GridView.builder(
                                      shrinkWrap: true,
                                      physics:
                                          const NeverScrollableScrollPhysics(),
                                      gridDelegate:
                                          const SliverGridDelegateWithFixedCrossAxisCount(
                                        crossAxisCount: width,
                                      ),
                                      itemCount: board.length,
                                      itemBuilder: (context, index) {
                                        return Square(
                                          playerChar: board[index],
                                          index: index,
                                          updateBoard: updateBoard,
                                        );
                                      },
                                    ),
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                      ),
                      TurnIndicador(currentPlayer: turn),
                    ],
                  ),
                )
              // Landscape Layout
              : LayoutBuilder(builder: (context, constraints) {
                  final maxWidth = constraints.biggest.width;
                  final maxHeight = constraints.biggest.height;
                  const padding = 6.0;
                  double size = maxWidth > maxHeight
                      ? maxHeight - padding * 10
                      : maxWidth;
                  return Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // Expanded(
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(top: 0.0),
                              child: ElevatedButton(
                                style: ButtonStyle(
                                  fixedSize: MaterialStateProperty.all<Size>(
                                    const Size(150, 40),
                                  ),
                                ),
                                onPressed: resetGame,
                                child: const Text('Resetear juego'),
                              ),
                            ),
                            Expanded(
                              child: Container(
                                width: size,
                                height: size,
                                margin: const EdgeInsets.only(top: 8.0),
                                // color: const Color.fromRGBO(117, 97, 209, 1),
                                decoration: BoxDecoration(
                                  color: const Color.fromRGBO(117, 97, 209, 1),
                                  borderRadius: BorderRadius.circular(14.0),
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: GridView.builder(
                                    shrinkWrap: true,
                                    physics:
                                        const NeverScrollableScrollPhysics(),
                                    gridDelegate:
                                        const SliverGridDelegateWithFixedCrossAxisCount(
                                      crossAxisCount: width,
                                    ),
                                    itemCount: board.length,
                                    itemBuilder: (context, index) {
                                      return Square(
                                        playerChar: board[index],
                                        index: index,
                                        updateBoard: updateBoard,
                                      );
                                    },
                                  ),
                                ),
                              ),
                            ),
                            // ),
                          ],
                        ),
                      ),
                      // ),
                      const SizedBox(width: 20),
                      TurnIndicador(currentPlayer: turn),
                    ],
                  );
                }),
        ),
        ConfettiWidget(
          confettiController: confettiController,
          emissionFrequency: 0.2,
          blastDirectionality: BlastDirectionality.explosive,
        )
      ]);
    });
  }
}
