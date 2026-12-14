import 'package:flutter/material.dart';

// Colours from the Figma "color palette" frame.
class AppColors {
  // indigo
  static const Color indigoDark = Color(0xFF252630);
  static const Color indigo = Color(0xFF3D405B);
  static const Color slate = Color(0xFF5A5D7E);
  static const Color slateLight = Color(0xFF7F83A1);

  // coral
  static const Color coralDark = Color(0xFF8E3B27);
  static const Color coral = Color(0xFFC65D43);
  static const Color coralLight = Color(0xFFEEA490);

  // sage
  static const Color sageDark = Color(0xFF318861);
  static const Color sage = Color(0xFF5E9C80);
  static const Color sageLight = Color(0xFF81B29A);
  static const Color sagePale = Color(0xFFA8CAB9);

  // butter
  static const Color butterDark = Color(0xFFE0A84F);
  static const Color butter = Color(0xFFF2CC8F);
  static const Color butterPale = Color(0xFFF9E4BF);

  static const Color mint = Color(0xFFDCEBE3);
  static const Color cream = Color(0xFFF4F1DE);
}

// The "clay" look: light fill, thin darker edge and a hard shadow straight down.
// depth = how far the shadow goes down (4 for cards and buttons, 2 for small things).
BoxDecoration clayBox(Color fill, Color edge, {double radius = 15, double depth = 4}) {
  return BoxDecoration(
    color: fill,
    borderRadius: BorderRadius.circular(radius),
    border: Border.all(color: edge),
    boxShadow: [BoxShadow(color: edge, offset: Offset(0, depth))],
  );
}
