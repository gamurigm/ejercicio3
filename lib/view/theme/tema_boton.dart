import 'package:flutter/material.dart'; 
import 'colores_esquema.dart';

class TemaBoton {
  static final  botonPrincipal = ElevatedButtonThemeData(
    style : ElevatedButton.styleFrom(
      backgroundColor: AppColors.primario,
      foregroundColor: AppColors.txtClaro,  
      elevation: 4,
      shadowColor: AppColors.sombra,
      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 14),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      textStyle: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
    )    
  );


  static final  botonSecundario = OutlinedButtonThemeData(
    style : OutlinedButton.styleFrom(
      foregroundColor: AppColors.secundario,  
      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      textStyle: TextStyle(fontSize: 14, fontWeight: FontWeight.w700),
      side: BorderSide(color: AppColors.primario, width: 1.5),
    )    
  );

}