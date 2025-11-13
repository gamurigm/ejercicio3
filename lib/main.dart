import 'package:flutter/material.dart';
import 'package:plantilla_mvc/view/banco_view.dart';
import 'package:plantilla_mvc/view/theme/index.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Banco Bandido de Peluche',
      theme: TemaGeneral.temaClaro,
      debugShowCheckedModeBanner: false,
      home: const BancoView(),
    );
  }
}
