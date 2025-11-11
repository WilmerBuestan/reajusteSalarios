import 'package:flutter/material.dart';
import 'themes/app_theme.dart';
import 'view/reajuste_vista.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Reajuste Salarial',

      // tema nuestro
      theme: AppTheme.getTheme(),

      home: const ReajusteVista(),
      debugShowCheckedModeBanner: false,
    );
  }
}