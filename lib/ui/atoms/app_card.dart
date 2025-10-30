import 'package:flutter/material.dart';
import '../../design/tokens/colors.dart';

class AppCard extends StatelessWidget {
  final Widget child;
  final EdgeInsets? padding;
  final VoidCallback? onTap;

  const AppCard({super.key, required this.child, this.padding, this.onTap});

  @override
  Widget build(BuildContext context) {
    final divider = Theme.of(context).dividerColor;
    return Material(
      color: Theme.of(context).cardTheme.color,
      borderRadius: const BorderRadius.all(Radius.circular(AppRadius.rLg)),
      child: InkWell(
        onTap: onTap,
        borderRadius: const BorderRadius.all(Radius.circular(AppRadius.rLg)),
        child: Ink(
          padding: padding ?? const EdgeInsets.all(AppSpace.s8),
          decoration: BoxDecoration(
            borderRadius: const BorderRadius.all(Radius.circular(AppRadius.rLg)),
            border: Border.all(color: divider.withOpacity(0.5)),
            boxShadow: AppShadows.card,
          ),
          child: child,
        ),
      ),
    );
  }
}
