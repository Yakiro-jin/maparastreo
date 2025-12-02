// componentes/Localizacion.dart
import 'package:geolocator/geolocator.dart';

Future<Map<String, double>> optenerUbicacion() async {
  try {
    // 1. Primero verificar permisos
    bool permisoConcedido = await tienePermiso();

    if (!permisoConcedido) {
      print("❌ Permiso de ubicación no concedido");
      return {}; // Retorna mapa vacío
    }

    // 2. Verificar si GPS está activo
    bool gpsActivo = await Geolocator.isLocationServiceEnabled();
    if (!gpsActivo) {
      print("⚠️ GPS no está activado");
      // Opcional: Pedir activar GPS
      return {};
    }

    // 3. Obtener ubicación con timeout
    Position position = await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high,
    ).timeout(Duration(seconds: 10)); // Timeout de 10 segundos

    print("✅ Ubicación obtenida: ${position.latitude}, ${position.longitude}");

    return {'latitude': position.latitude, 'longitude': position.longitude};
  } catch (e) {
    print("❌ Error obteniendo ubicación: $e");
    return {}; // Retorna mapa vacío en caso de error
  }
}

Future<bool> tienePermiso() async {
  try {
    LocationPermission permiso = await Geolocator.checkPermission();

    print("📱 Estado actual del permiso: $permiso");

    if (permiso == LocationPermission.denied) {
      // Pedir permiso al usuario
      print("🔔 Pidiendo permiso al usuario...");
      permiso = await Geolocator.requestPermission();
    }

    if (permiso == LocationPermission.deniedForever) {
      print("🚫 Usuario denegó permanentemente el permiso");
      // Podrías abrir configuraciones aquí
      return false;
    }

    final tienePermiso =
        permiso == LocationPermission.always ||
        permiso == LocationPermission.whileInUse;

    print(tienePermiso ? "✅ Permiso concedido" : "❌ Permiso no concedido");

    return tienePermiso;
  } catch (e) {
    print("❌ Error verificando permisos: $e");
    return false;
  }
}

// Función adicional para abrir configuraciones
Future<void> abrirConfiguraciones() async {
  // Necesitarías permission_handler para esto
  // await openAppSettings();
  print("📱 Por favor, habilita los permisos manualmente en Configuración");
}
