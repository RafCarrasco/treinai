import 'package:flutter/material.dart';

class PlansAdminPage extends StatelessWidget {
  const PlansAdminPage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Planos & Atribuições (Admin)')),
      body: const Center(
        child: Text('Escolher atleta por e-mail/CPF e criar assignments.'),
      ),
    );
  }
}
