import 'package:flutter/material.dart';

class ExercisesAdminPage extends StatelessWidget {
  const ExercisesAdminPage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Exercícios (Admin)')),
      body: const Center(
        child: Text('CRUD de exercícios + upload para Storage.'),
      ),
    );
  }
}

