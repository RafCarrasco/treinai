import 'package:flutter/material.dart';

class WorkoutsAdminPage extends StatelessWidget {
  const WorkoutsAdminPage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Treinos (Admin)')),
      body: const Center(
        child: Text('Montagem de treinos (itens, setSchema, note, descanso).'),
      ),
    );
  }
}
