import 'package:flutter/material.dart';
import 'package:confetti/confetti.dart';

class TicTacToeScreen extends StatefulWidget {
  const TicTacToeScreen({super.key});

  @override
  State<TicTacToeScreen> createState() => _TicTacToeScreenState();
}

class _TicTacToeScreenState extends State<TicTacToeScreen> {
  List<String> board = List.filled(9, '');
  String currentPlayer = 'X';
  String winner = '';
  List<int> winningLine = [];

  int xWins = 0;
  int oWins = 0;

  late ConfettiController _confettiController;

  @override
  void initState() {
    super.initState();
    _confettiController =
        ConfettiController(duration: const Duration(seconds: 3));
  }

  @override
  void dispose() {
    _confettiController.dispose();
    super.dispose();
  }

  void _onTap(int index) {
    if (board[index] == '' && winner == '') {
      setState(() {
        board[index] = currentPlayer;
        _checkWinner();
        if (winner == '') {
          currentPlayer = currentPlayer == 'X' ? 'O' : 'X';
        } else if (winner != 'Draw') {
          _confettiController.play(); // Confetti on win
        }
      });
    }
  }

  void _checkWinner() {
    const List<List<int>> winPatterns = [
      [0, 1, 2],
      [3, 4, 5],
      [6, 7, 8],
      [0, 3, 6],
      [1, 4, 7],
      [2, 5, 8],
      [0, 4, 8],
      [2, 4, 6],
    ];

    for (var pattern in winPatterns) {
      String a = board[pattern[0]];
      String b = board[pattern[1]];
      String c = board[pattern[2]];

      if (a != '' && a == b && b == c) {
        winner = a;
        winningLine = pattern;

        if (winner == 'X') {
          xWins++;
        } else if (winner == 'O') {
          oWins++;
        }

        _showSnackBar('Winner: $winner 🎉');
        return;
      }
    }

    if (!board.contains('')) {
      winner = 'Draw';
      _showSnackBar('Game Draw! 🤝');
    }
  }

  void _showSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Center(
          child: Text(
            message,
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
        ),
        behavior: SnackBarBehavior.floating,
        backgroundColor: const Color.fromARGB(255, 19, 19, 19).withOpacity(0.8),
        duration: const Duration(seconds: 3),
        margin: const EdgeInsets.symmetric(horizontal: 50, vertical: 200),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      ),
    );
  }

  void _resetGame() {
    setState(() {
      board = List.filled(9, '');
      currentPlayer = 'X';
      winner = '';
      winningLine = [];
    });
    _confettiController.stop();
  }

  Color _getTileColor(int index) {
    if (winningLine.contains(index)) {
      return const Color.fromARGB(255, 254, 254, 251).withOpacity(0.9);
    }
    return Colors.white.withOpacity(0.85);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color.fromRGBO(253, 200, 48, 1), Color.fromRGBO(243, 115, 53, 1)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Stack(
          alignment: Alignment.center,
          children: [
            Column(
              children: [
                const SizedBox(height: 90),

                
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'X wins: $xWins',
                        style: const TextStyle(
                            fontSize: 35, fontWeight: FontWeight.bold, color: Colors.white),
                      ),
                      const Spacer(),
                      Text(
                        'O wins: $oWins',
                        style: const TextStyle(
                            fontSize: 35, fontWeight: FontWeight.bold, color: Colors.white),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 30),

                Text(
                  'Current Player: $currentPlayer',
                  style: const TextStyle(fontSize: 30, fontWeight: FontWeight.bold, color: Colors.white),
                ),
                GridView.builder(
                  shrinkWrap: true,
                  itemCount: 9,
                  gridDelegate:
                      const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 3),
                  itemBuilder: (context, index) {
                    return GestureDetector(
                      onTap: () => _onTap(index),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 300),
                        margin: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: _getTileColor(index),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Center(
                          child: AnimatedSwitcher(
                            duration: const Duration(milliseconds: 200),
                            transitionBuilder: (child, animation) =>
                                ScaleTransition(scale: animation, child: child),
                            child: Text(
                              board[index],
                              key: ValueKey(board[index]),
                              style: TextStyle(
                                fontSize: 50,
                                color: board[index] == 'X'
                                    ? Colors.red
                                    : Colors.blue,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),

                const SizedBox(height: 40),

                const SizedBox(height:20),

                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color.fromARGB(255, 248, 241, 243),
                    padding: const EdgeInsets. symmetric(horizontal: 50, vertical: 10),
                    
                    textStyle: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  onPressed: _resetGame,
                  child: const Text('Reset', style: TextStyle(color: Colors.black)),
                ),
              ],
            ),

            // ---------- Confetti Animation ----------
            ConfettiWidget(
              confettiController: _confettiController,
              blastDirectionality: BlastDirectionality.explosive,
              emissionFrequency: 0.05,
              numberOfParticles: 30,
              gravity: 0.2,
              colors: const [Colors.red, Colors.blue, Colors.green, Colors.orange],
            ),
          ],
        ),
      ),
    );
  }
}
