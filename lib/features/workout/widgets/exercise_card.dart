// lib/features/workout/widgets/exercise_card.dart
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:treinai/features/workout/widgets/exercise_media_sheet.dart';

class ExerciseCard extends StatelessWidget {
  final Map<String, dynamic> item; // <-- ADICIONEI
  const ExerciseCard({super.key, required this.item}); // <-- ADICIONEI

  @override
  Widget build(BuildContext context) {
    final exerciseId = item['exerciseId'] as String;
    final setSchema = List<int>.from(item['setSchema'] ?? const <int>[]);
    final restOverride = item['restSecOverride'] as int?;
    final note = item['note'] as String?;

    return FutureBuilder<DocumentSnapshot<Map<String, dynamic>>>(
      future: FirebaseFirestore.instance.doc('exercises/$exerciseId').get(),
      builder: (context, snap) {
        if (!snap.hasData) {
          return const Card(
            child: ListTile(title: Text('Carregando exercício...')),
          );
        }

        final ex = snap.data!.data() ?? <String, dynamic>{};
        final name = (ex['name'] as String?) ?? 'Exercício';
        final desc =
            (note != null && note.isNotEmpty) ? note : (ex['description'] as String? ?? '');
        final defaultRest = ex['defaultRestSec'] as int? ?? 60;
        final rest = restOverride ?? defaultRest;
        final media = List<Map<String, dynamic>>.from(ex['media'] ?? const []);

        return Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(name, style: Theme.of(context).textTheme.titleMedium),
                    IconButton(
                      icon: const Icon(Icons.image),
                      onPressed: () => showModalBottomSheet(
                        context: context,
                        showDragHandle: true,
                        builder: (_) => ExerciseMediaSheet(media: media),
                      ),
                    ),
                  ],
                ),
                if (desc.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 8.0),
                    child: Text(desc, style: Theme.of(context).textTheme.bodySmall),
                  ),
                Text('Séries: ${setSchema.map((r) => '1x$r').join(' / ')}'),
                Text('Descanso: ${rest}s'),
                const SizedBox(height: 8),
                Align(
                  alignment: Alignment.centerRight,
                  child: OutlinedButton.icon(
                    onPressed: () {/* abrir timer */},
                    icon: const Icon(Icons.timer),
                    label: const Text('Timer'),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
