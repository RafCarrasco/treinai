import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:go_router/go_router.dart';
import 'package:treinai/ui/molecules/workout_card.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    final uid = FirebaseAuth.instance.currentUser!.uid;

    final assigns = FirebaseFirestore.instance
        .collection('users/$uid/assignments')
        .snapshots();

    return Scaffold(
      appBar: AppBar(title: const Text('Treinaí')),
      body: StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
        stream: assigns,
        builder: (context, snap) {
          if (!snap.hasData) {
            return const Center(child: CircularProgressIndicator());
          }
          final docs = snap.data!.docs;
          if (docs.isEmpty) {
            return const Center(child: Text('Nenhum treino atribuído ainda.'));
          }

          return ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: docs.length,
            separatorBuilder: (_, __) => const SizedBox(height: 12),
            itemBuilder: (context, i) {
              final workoutId = docs[i].id;

              return FutureBuilder<DocumentSnapshot<Map<String, dynamic>>>(
                future: FirebaseFirestore.instance.doc('workouts/$workoutId').get(),
                builder: (context, w) {
                  if (!w.hasData) {
                    return const Card(
                      child: ListTile(title: Text('Carregando...')),
                    );
                  }
                  final data = w.data!.data() ?? <String, dynamic>{};
                  final letter = (data['letter'] as String?)?.toUpperCase() ?? '?';
                  final title  = data['title'] as String? ?? 'Treino';

                  final exercises = (data['exerciseItems'] as List?)?.length ?? 0;
                  final estMin    = (data['estimatedMin'] as int?) ?? 45;

                  return WorkoutCard(
                    letter: letter,
                    title: title,
                    exercises: exercises,
                    estimatedMin: estMin,
                    onStart: () => context.go('/workout/$workoutId'),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}
