import 'package:flutter/material.dart';
import '../../datas/models/user_model.dart';
import '../../datas/services/memory_data_service.dart';

class Exercise3Screen extends StatefulWidget {
  const Exercise3Screen({super.key});

  @override
  State<Exercise3Screen> createState() => _Exercise3ScreenState();
}

class _Exercise3ScreenState extends State<Exercise3Screen> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _lastNameCtrl = TextEditingController();
  final _passCtrl = TextEditingController();

  void _submit() {
    if (_formKey.currentState!.validate()) {
      MemoryDataService.users.add(UserModel(
        name: _nameCtrl.text,
        lastName: _lastNameCtrl.text,
        password: _passCtrl.text,
      ));
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Ejercicio 3')),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            TextFormField(controller: _nameCtrl, decoration: const InputDecoration(labelText: 'Nombre'), validator: (v) => v!.isEmpty ? 'Requerido' : null),
            TextFormField(controller: _lastNameCtrl, decoration: const InputDecoration(labelText: 'Apellido'), validator: (v) => v!.isEmpty ? 'Requerido' : null),
            TextFormField(controller: _passCtrl, decoration: const InputDecoration(labelText: 'Contraseña'), obscureText: true, validator: (v) => v!.length < 6 ? 'Mínimo 6 chars' : null),
            const SizedBox(height: 20),
            ElevatedButton(onPressed: _submit, child: const Text('Registrar'))
          ],
        ),
      ),
    );
  }
}
