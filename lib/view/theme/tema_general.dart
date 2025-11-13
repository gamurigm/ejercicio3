import 'package:flutter/material.dart';
import 'tipografia.dart';
import 'colores_esquema.dart';
import 'tema_appbar.dart';
import 'tema_formulario.dart';
import 'tema_boton.dart';



class TemaGeneral {
  static ThemeData temaClaro = ThemeData(
    useMaterial3: true,

    colorScheme: ColorScheme(
      brightness: Brightness.light,
      primary: AppColors.primario,
      onPrimary: AppColors.txtClaro,
      secondary: AppColors.secundario,
      onSecondary: AppColors.txtClaro,
      surface: AppColors.superficie,
      onSurface: AppColors.txtOscuro,
      error: AppColors.error,
      onError: AppColors.txtClaro,
    ),
    textTheme: TipografiaApp.texto.apply(bodyColor: AppColors.txtOscuro),
    appBarTheme: TemaAppBar.temaAppBar,
    elevatedButtonTheme: TemaBoton.botonPrincipal,
    outlinedButtonTheme: TemaBoton.botonSecundario,
    inputDecorationTheme: TemaFormulario.campoTexto,
    scaffoldBackgroundColor: AppColors.fondoClaro,
  );
}

