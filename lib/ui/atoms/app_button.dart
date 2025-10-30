import 'package:flutter/material.dart';
import '../../design/tokens/colors.dart';

enum AppButtonVariant { primary, outline, secondary, ghost }

class AppButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final AppButtonVariant variant;
  final IconData? icon;
  final EdgeInsets? padding;
  final double radius;

  const AppButton({
    super.key,
    required this.label,
    this.onPressed,
    this.variant = AppButtonVariant.primary,
    this.icon,
    this.padding,
    this.radius = AppRadius.r2xl,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    Color bg, fg, border;
    List<BoxShadow> shadow = const [];
    switch (variant) {
      case AppButtonVariant.primary:
        bg = Colors.transparent; fg = Colors.white; border = Colors.transparent; shadow = AppShadows.card; break;
      case AppButtonVariant.secondary:
        bg = Colors.white; fg = AppColors.primary; border = Colors.transparent; break;
      case AppButtonVariant.outline:
        bg = Colors.transparent; fg = cs.primary;
        border = (cs.brightness == Brightness.dark) ? AppColors.borderDark : AppColors.borderLight;
        break;
      case AppButtonVariant.ghost:
        bg = Colors.transparent; fg = cs.primary; border = Colors.transparent; break;
    }

    return InkWell(
      onTap: onPressed,
      borderRadius: BorderRadius.circular(radius),
      child: Ink(
        decoration: BoxDecoration(
          color: variant == AppButtonVariant.primary ? null : bg,
          gradient: variant == AppButtonVariant.primary
              ? const LinearGradient(
                  colors: [AppColors.primary, AppColors.secondary],
                  begin: Alignment.centerLeft, end: Alignment.centerRight)
              : null,
          border: Border.all(color: border),
          borderRadius: BorderRadius.circular(radius),
          boxShadow: shadow,
        ),
        padding: padding ?? const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        child: Row(mainAxisSize: MainAxisSize.min, children: [
          if (icon != null) ...[
            Icon(icon, size: 18, color: fg),
            const SizedBox(width: 8),
          ],
          Text(label, style: TextStyle(color: fg, fontWeight: FontWeight.w700)),
        ]),
      ),
    );
  }
}
