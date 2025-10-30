import 'package:flutter/material.dart';

class AppColors {
  static const primary = Color(0xFFF9611F);
  static const secondary = Color(0xFFEB6347);
  static const success = Color(0xFF16A249);

  // LIGHT
  static const bgLight = Color(0xFFFFFFFF);
  static const surfaceLight = Color(0xFFFFFFFF);
  static const onSurfaceLight = Color(0xFF0B0B0E);
  static const mutedLight = Color(0xFF71717A);
  static const accentLight = Color(0xFFF4F4F5);
  static const borderLight = Color(0xFFE4E4E7);

  // DARK
  static const bgDark = Color(0xFF0B0B0E);
  static const surfaceDark = Color(0xFF17171C);
  static const onSurfaceDark = Color(0xFFFAFAFA);
  static const mutedDark = Color(0xFF9F9FA8);
  static const accentDark = Color(0xFF27272A);
  static const borderDark = Color(0xFF303036);

  static const energyGlow = Color(0xFFFF824D);
  static const energyEnd  = Color(0xFFF67B55);

  static const cardShadow = Color(0x26F9611F); 
}

class AppRadius {
  static const rSm = 8.0;
  static const rMd = 12.0;
  static const rLg = 16.0;
  static const r2xl = 20.0;
}

class AppSpace {
  static const s2 = 8.0;
  static const s4 = 12.0;
  static const s6 = 16.0;
  static const s8 = 20.0;
  static const s12 = 28.0;
  static const s16 = 36.0;
}

class AppShadows {
  static const card = [
    BoxShadow(color: AppColors.cardShadow, blurRadius: 20, spreadRadius: -2, offset: Offset(0, 4)),
  ];
}
