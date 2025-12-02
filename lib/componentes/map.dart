import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:maparastreo/componentes/Localizacion.dart';

class Mapa extends StatefulWidget {
  const Mapa({super.key});

  @override
  State<Mapa> createState() => _MapaState();
}

class _MapaState extends State<Mapa> {
  double? lat;
  double? long;
  bool cargando = true; // ← Añadir estado de carga

  @override
  void initState() {
    super.initState();
    cargarUbicacion();
  }

  Future<void> cargarUbicacion() async {
    Map<String, double> ubicacion = await optenerUbicacion();
    setState(() {
      lat = ubicacion['latitude'];
      long = ubicacion['longitude'];
      cargando = false; // ← Cambiar estado cuando termine
    });
  }

  @override
  Widget build(BuildContext context) {
    // Mostrar loading mientras carga
    if (cargando) {
      return Center(child: CircularProgressIndicator());
    }

    // Verificar que tenemos datos
    if (lat == null || long == null) {
      return Center(child: Text("No se pudo obtener ubicación"));
    }

    // Solo mostrar mapa cuando tenemos datos
    return FlutterMap(
      options: MapOptions(
        center: LatLng(lat!, long!),
        zoom: 15.0, // ← Agregar zoom
      ),
      children: [
        TileLayer(
          urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
          userAgentPackageName: 'com.example.miapp',
        ),
        // Agregar marcador
        MarkerLayer(
          markers: [
            Marker(
              point: LatLng(lat!, long!),
              builder: (ctx) => Icon(Icons.location_pin, color: Colors.red),
            ),
          ],
        ),
      ],
    );
  }
}
