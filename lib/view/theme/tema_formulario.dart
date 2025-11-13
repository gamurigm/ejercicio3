import 'package:flutter/material.dart';
import 'colores_esquema.dart';


class TemaFormulario{
  static final campoTexto = InputDecorationTheme(
    filled: true,
    fillColor: AppColors.fondoTerciario,
    labelStyle: TextStyle(
      color: AppColors.txtOscuro,
      fontWeight: FontWeight.w500
    ),
    prefixIconColor: AppColors.primario,
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: BorderSide(color: AppColors.borde, width: 1)
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: BorderSide(color: AppColors.bordeFocus, width: 2)
    ),
  
  );
}

