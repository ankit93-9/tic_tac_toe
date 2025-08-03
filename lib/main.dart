import 'package:flutter/material.dart';
import 'package:tic_toe_game/screens/splash_screen.dart';



void main() {
  runApp(const TicTacToeApp());
}

class TicTacToeApp extends StatelessWidget {
  const TicTacToeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Tic Tac Toe',
      theme: ThemeData(primarySwatch: Colors.red),
      home: const SplashScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

