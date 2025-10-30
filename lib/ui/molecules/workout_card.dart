import 'package:flutter/material.dart';
import '../../design/tokens/colors.dart';
import '../atoms/app_card.dart';
import '../atoms/app_button.dart';

class WorkoutCard extends StatelessWidget {
  final String letter;
  final String title;
  final int exercises;
  final int estimatedMin;
  final VoidCallback? onStart;

  const WorkoutCard({
    super.key,
    required this.letter,
    required this.title,
    required this.exercises,
    required this.estimatedMin,
    this.onStart,
  });

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          Container(
            width: 44, height: 44,
            decoration: BoxDecoration(
              color: AppColors.primary.withOpacity(.1),
              border: Border.all(color: Theme.of(context).dividerColor),
              borderRadius: const BorderRadius.all(Radius.circular(AppRadius.rMd)),
            ),
            alignment: Alignment.center,
            child: const Text('A', style: TextStyle(fontWeight: FontWeight.w900, fontSize: 18, color: AppColors.primary)),
          ),
          AppButton(label: '', icon: Icons.play_arrow_rounded, onPressed: onStart, padding: const EdgeInsets.all(10), radius: 12),
        ]),
        const SizedBox(height: 12),
        Text(title, style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800)),
        const SizedBox(height: 8),
        Row(children: [
          _Pill(text: '$exercises exercícios'),
          const SizedBox(width: 8),
          _Pill(text: '~$estimatedMin min'),
        ]),
      ]),
    );
  }
}

class _Pill extends StatelessWidget {
  final String text;
  const _Pill({required this.text});
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: (Theme.of(context).brightness == Brightness.dark) ? AppColors.accentDark : AppColors.accentLight,
        borderRadius: const BorderRadius.all(Radius.circular(999)),
        border: Border.all(color: Theme.of(context).dividerColor.withOpacity(0.5)),
      ),
      child: Text(text, style: Theme.of(context).textTheme.labelMedium),
    );
  }
}
