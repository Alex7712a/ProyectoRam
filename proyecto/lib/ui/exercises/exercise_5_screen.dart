import 'dart:math';
import 'package:flutter/material.dart';

class Exercise5Screen extends StatefulWidget {
  const Exercise5Screen({super.key});

  @override
  State<Exercise5Screen> createState() => _Exercise5ScreenState();
}

class _Exercise5ScreenState extends State<Exercise5Screen> {
  int _playerScore = 0;
  int _cpuScore = 0;
  String _result = 'Comienza a jugar';

  void _play(int playerChoice) {
    final cpuChoice = Random().nextInt(3);
    setState(() {
      if (playerChoice == cpuChoice) {
        _result = 'Empate';
      } else if ((playerChoice == 0 && cpuChoice == 2) || (playerChoice == 1 && cpuChoice == 0) || (playerChoice == 2 && cpuChoice == 1)) {
        _result = 'Ganaste';
        _playerScore++;
      } else {
        _result = 'Perdiste';
        _cpuScore++;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Ejercicio 5')),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          Text('Jugador: $_playerScore | CPU: $_cpuScore', style: Theme.of(context).textTheme.headlineSmall),
          Text(_result, style: Theme.of(context).textTheme.headlineMedium),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              IconButton(onPressed: () => _play(0), icon: const Text('✊', style: TextStyle(fontSize: 40))),
              IconButton(onPressed: () => _play(1), icon: const Text('🖐️', style: TextStyle(fontSize: 40))),
              IconButton(onPressed: () => _play(2), icon: const Text('✌️', style: TextStyle(fontSize: 40))),
            ],
          ),
        ],
      ),
    );
  }
}
