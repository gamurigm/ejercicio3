import 'package:flutter/material.dart';
import 'colores_esquema.dart';

class TipografiaApp {
  static final TextTheme texto = TextTheme(
    displayLarge: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: AppColors.txtOscuro),
    displayMedium: TextStyle(fontSize: 20, fontWeight: FontWeight.w600, color: AppColors.txtOscuro),
    displaySmall: TextStyle(fontSize: 16, fontWeight: FontWeight.w500, color: AppColors.txtOscuro),
    titleLarge: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: AppColors.txtOscuro),
    labelLarge: TextStyle(fontSize: 14, fontWeight: FontWeight.normal, color: AppColors.txtSecundario),
    bodyMedium: TextStyle(fontSize: 16, fontWeight: FontWeight.normal, color: AppColors.txtOscuro),
  );
}