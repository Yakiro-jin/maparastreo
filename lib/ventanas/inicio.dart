import 'package:flutter/material.dart';
import 'package:maparastreo/componentes/map.dart';

class Inicio extends StatefulWidget {
  Inicio({super.key});
  @override
  State<Inicio> createState() => _InicioState();
}

class _InicioState extends State<Inicio> {
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Column(
      children: [
        Text("hola"),
        Container(height: size.height / 1.2, child: Mapa()),
      ],
    );
  }
}
