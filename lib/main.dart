import 'package:flutter/material.dart';
import 'package:maparastreo/componentes/barra_app.dart';
import 'package:maparastreo/ventanas/inicio.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: const Barraapp(),
        body: Center(child: Inicio()),
      ),
    );
  }
}
