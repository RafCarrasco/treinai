// lib/features/workout/widgets/exercise_media_sheet.dart
import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';

class ExerciseMediaSheet extends StatelessWidget {
  final List<Map<String, dynamic>> media;
  const ExerciseMediaSheet({super.key, required this.media});

  @override
  Widget build(BuildContext context) {
    if (media.isEmpty) {
      return const Padding(
        padding: EdgeInsets.all(16),
        child: Text('Sem mídia.'),
      );
    }

    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: media.length,
      separatorBuilder: (_, __) => const SizedBox(height: 12),
      itemBuilder: (_, i) {
        final url = (media[i]['url'] as String?) ?? '';
        if (url.isEmpty) return const SizedBox.shrink();

        return ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: CachedNetworkImage(
            imageUrl: url,
            fit: BoxFit.cover,
            progressIndicatorBuilder: (_, __, p) =>
                Center(child: CircularProgressIndicator(value: p.progress)),
            errorWidget: (_, __, ___) =>
                const SizedBox(height: 160, child: Center(child: Icon(Icons.broken_image))),
          ),
        );
      },
    );
  }
}
