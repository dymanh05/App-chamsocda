import 'package:flutter/material.dart';

class AppColors {
  // --- Primary Palette ---
  static const Color primary = Color(0xFF4A7C6F);       // Sage green đậm
  static const Color primaryLight = Color(0xFF7FAF9E);  // Sage green nhạt
  static const Color primarySurface = Color(0xFFEAF3EF); // Sage rất nhạt (background cards)

  // --- Accent ---
  static const Color accent = Color(0xFFD4956A);        // Terracotta ấm
  static const Color accentLight = Color(0xFFF5E6D8);   // Terracotta nhạt

  // --- Neutrals ---
  static const Color background = Color(0xFFF8F6F2);    // Cream trắng ngà
  static const Color surface = Color(0xFFFFFFFF);
  static const Color surfaceVariant = Color(0xFFF2EDE8); // Beige nhạt

  // --- Text ---
  static const Color textPrimary = Color(0xFF1E2A25);   // Gần đen xanh
  static const Color textSecondary = Color(0xFF5A6E67); // Xám xanh
  static const Color textHint = Color(0xFFAABBB5);      // Hint xám nhạt

  // --- Status ---
  static const Color success = Color(0xFF5DA88A);
  static const Color warning = Color(0xFFE8A838);
  static const Color error = Color(0xFFD96B5A);

  // --- Bottom Nav ---
  static const Color navBackground = Color(0xFFFFFFFF);
  static const Color navSelected = Color(0xFF4A7C6F);
  static const Color navUnselected = Color(0xFFAABBB5);

  // --- Gradients ---
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [Color(0xFF4A7C6F), Color(0xFF7FAF9E)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient heroGradient = LinearGradient(
    colors: [Color(0xFFEAF3EF), Color(0xFFF8F6F2)],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );
}