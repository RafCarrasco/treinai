import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:treinai/features/workout/widgets/exercise_card.dart';

class WorkoutPage extends StatelessWidget {
  final String id;
  const WorkoutPage({super.key, required this.id});

  @override
  Widget build(BuildContext context) {
    final doc = FirebaseFirestore.instance.doc('workouts/$id').snapshots();
    return Scaffold(
      appBar: AppBar(title: const Text('Treino')),
      body: StreamBuilder<DocumentSnapshot<Map<String, dynamic>>>(
        stream: doc,
        builder: (context, snap) {
          if (!snap.hasData)
            return const Center(child: CircularProgressIndicator());
          final w = snap.data!.data()!;
          final title = w['title'] ?? 'Treino';
          final items = List<Map<String, dynamic>>.from(
            w['exerciseItems'] ?? const [],
          );
          items.sort((a, b) => (a['order'] ?? 0).compareTo(b['order'] ?? 0));
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Text(title, style: Theme.of(context).textTheme.headlineSmall),
              const SizedBox(height: 12),
              for (final item in items) ExerciseCard(item: item),
              const SizedBox(height: 24),
              FilledButton(
                onPressed: () {
                  /* salvar log */
                },
                child: const Text('Finalizar'),
              ),
            ],
          );
        },
      ),
    );
  }
}
