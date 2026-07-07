import 'package:flutter/material.dart';

/// Paleta de cores extraída do protótipo do Figma (tons laranja/terracota).
class AppColors {
  AppColors._();

  static const Color primary = Color(0xFFEA580C); // laranja principal
  static const Color primaryDark = Color(0xFFC2410C); // laranja escuro (hover/pressed)
  static const Color accent = Color(0xFFFDBA74); // laranja claro (detalhes)
  static const Color border = Color(0xFFFED7AA); // bordas suaves
  static const Color background = Color(0xFFFFF7ED); // fundo geral
  static const Color textSecondary = Color(0xFF9A3412); // texto secundário
  static const Color textDark = Color(0xFF1C0A00); // texto principal escuro
  static const Color success = Color(0xFF16A34A); // verde de confirmação/entrega grátis
  static const Color white = Colors.white;
}

/// Estilos de texto reutilizados nas telas (aproximando Nunito/Playfair Display).
class AppText {
  AppText._();

  static const TextStyle heading = TextStyle(
    fontFamily: 'Georgia', // aproximação serifada de Playfair Display
    fontWeight: FontWeight.w700,
    color: AppColors.textDark,
  );

  static const TextStyle title = TextStyle(
    fontWeight: FontWeight.w900,
    color: AppColors.textDark,
  );

  static const TextStyle body = TextStyle(
    fontWeight: FontWeight.w600,
    color: AppColors.textSecondary,
  );

  static const TextStyle label = TextStyle(
    fontWeight: FontWeight.w900,
    color: AppColors.primaryDark,
    letterSpacing: 0.5,
  );
}
