import 'package:flutter/services.dart';

class ScreenProtectionService {
  static const MethodChannel _channel = MethodChannel('com.example.nocap/screen_protection');

  /// Habilita la protección contra capturas de pantalla
  static Future<bool> enableScreenProtection() async {
    try {
      final bool result = await _channel.invokeMethod('enableScreenProtection');
      return result;
    } on PlatformException catch (e) {
      print('Error al habilitar protección de pantalla: ${e.message}');
      return false;
    }
  }

  /// Deshabilita la protección contra capturas de pantalla
  static Future<bool> disableScreenProtection() async {
    try {
      final bool result = await _channel.invokeMethod('disableScreenProtection');
      return result;
    } on PlatformException catch (e) {
      print('Error al deshabilitar protección de pantalla: ${e.message}');
      return false;
    }
  }
}
