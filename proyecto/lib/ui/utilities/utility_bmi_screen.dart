import 'package:flutter/material.dart';

class UtilityBmiScreen extends StatefulWidget {
  const UtilityBmiScreen({super.key});

  @override
  State<UtilityBmiScreen> createState() => _UtilityBmiScreenState();
}

class _UtilityBmiScreenState extends State<UtilityBmiScreen> {
  final _formKey = GlobalKey<FormState>();
  final _heightCtrl = TextEditingController();
  final _weightCtrl = TextEditingController();

  void _calculate() {
    if (_formKey.currentState!.validate()) {
      final h = double.parse(_heightCtrl.text);
      final w = double.parse(_weightCtrl.text);
      final bmi = w / (h * h);
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Tu IMC es ${bmi.toStringAsFixed(2)}')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Calculadora IMC')),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            TextFormField(controller: _heightCtrl, decoration: const InputDecoration(labelText: 'Altura (m)'), keyboardType: TextInputType.number, validator: (v) => (double.tryParse(v ?? '') ?? 0) <= 0 ? 'Número positivo' : null),
            TextFormField(controller: _weightCtrl, decoration: const InputDecoration(labelText: 'Peso (kg)'), keyboardType: TextInputType.number, validator: (v) => (double.tryParse(v ?? '') ?? 0) <= 0 ? 'Número positivo' : null),
            const SizedBox(height: 20),
            ElevatedButton(onPressed: _calculate, child: const Text('Calcular'))
          ],
        ),
      ),
    );
  }
}
