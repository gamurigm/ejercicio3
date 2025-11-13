
import 'package:flutter/material.dart';
import 'colores_esquema.dart';


class TemaAppBar {

  static const AppBarTheme temaAppBar = AppBarTheme(
    backgroundColor: AppColors.primario,
    foregroundColor: AppColors.txtClaro,
    centerTitle: true,
    elevation: 4,
    surfaceTintColor: AppColors.primario,
    titleTextStyle: TextStyle(
      fontSize: 18,
      fontWeight: FontWeight.w700,
      color: AppColors.txtClaro,
    ),
    iconTheme: IconThemeData(color: AppColors.txtClaro),
    toolbarTextStyle: TextStyle(color: AppColors.txtClaro),
  );
}
