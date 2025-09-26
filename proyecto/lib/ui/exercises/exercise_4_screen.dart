import 'package:flutter/material.dart';
import '../../datas/services/memory_data_service.dart';

class Exercise4Screen extends StatelessWidget {
  const Exercise4Screen({super.key});

  @override
  Widget build(BuildContext context) {
    final users = MemoryDataService.users;
    return Scaffold(
      appBar: AppBar(title: const Text('Ejercicio 4')),
      body: users.isEmpty
          ? const Center(child: Text('No hay usuarios.'))
          : ListView.builder(
              itemCount: users.length,
              itemBuilder: (context, index) {
                final user = users[index];
                return ListTile(
                  leading: const Icon(Icons.person),
                  title: Text('${user.name} ${user.lastName}'),
                );
              },
            ),
    );
  }
}
