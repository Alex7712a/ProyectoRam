import 'dart:math';
import 'package:flutter/material.dart';

class UtilityGameScreen extends StatefulWidget {
  const UtilityGameScreen({super.key});

  @override
  State<UtilityGameScreen> createState() => _UtilityGameScreenState();
}

class _UtilityGameScreenState extends State<UtilityGameScreen> {
  int _playerScore = 0;
  int _cpuScore = 0;
  String _choice = 'par';
  int? _number;

  void _play() {
    if (_number == null) return;
    final cpuNumber = Random().nextInt(6);
    final sum = _number! + cpuNumber;
    if ((sum.isEven && _choice == 'par') || (sum.isOdd && _choice == 'impar')) {
      _playerScore++;
    } else {
      _cpuScore++;
    }
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('La suma fue $sum')));
    setState(() => _number = null);
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Juego: Par o Impar')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text('Jugador: $_playerScore | CPU: $_cpuScore', textAlign: TextAlign.center, style: Theme.of(context).textTheme.headlineSmall),
            SegmentedButton<String>(
              segments: const [ButtonSegment(value: 'par', label: Text('Par')), ButtonSegment(value: 'impar', label: Text('Impar'))],
              selected: {_choice},
              onSelectionChanged: (s) => setState(() => _choice = s.first),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: List.generate(6, (i) => ChoiceChip(label: Text('$i'), selected: _number == i, onSelected: (s) => setState(() => _number = i))),
            ),
            ElevatedButton(onPressed: _play, child: const Text('Jugar')),
          ],
        ),
      ),
    );
  }
}
