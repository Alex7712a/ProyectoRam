import 'package:flutter/material.dart';

class UtilityNotesScreen extends StatefulWidget {
  const UtilityNotesScreen({super.key});

  @override
  State<UtilityNotesScreen> createState() => _UtilityNotesScreenState();
}

class _UtilityNotesScreenState extends State<UtilityNotesScreen> {
  final List<String> _notes = [];
  final _controller = TextEditingController();

  void _addNote() {
    if (_controller.text.isNotEmpty) {
      setState(() => _notes.add(_controller.text));
      _controller.clear();
      FocusScope.of(context).unfocus();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Notas Rápidas'),
        actions: [IconButton(onPressed: () => setState(() => _notes.clear()), icon: const Icon(Icons.delete))],
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: _notes.length,
              itemBuilder: (context, index) => ListTile(title: Text(_notes[index])),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              controller: _controller,
              decoration: InputDecoration(
                labelText: 'Nueva nota',
                suffixIcon: IconButton(icon: const Icon(Icons.add), onPressed: _addNote),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
