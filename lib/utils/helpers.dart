import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'dart:io';

/// 🧠 Conjunto de funciones utilitarias generales para Canal 7 Neuquén.
class AppHelpers {
  /// 🌍 Abre una URL externa en el navegador del sistema.
  static Future<void> openUrlExternally(
    BuildContext context,
    String url,
  ) async {
    final Uri uri = Uri.parse(url);

    try {
      if (await canLaunchUrl(uri)) {
        await launchUrl(uri, mode: LaunchMode.externalApplication);
      } else {
        showSnackBar(context, "No se pudo abrir el enlace externo.");
      }
    } catch (e) {
      showSnackBar(context, "Error al intentar abrir el enlace: $e");
    }
  }

  /// 🪄 Muestra un mensaje tipo snackbar con estilo uniforme.
  static void showSnackBar(
    BuildContext context,
    String message, {
    Color backgroundColor = const Color(0xFF801E2B),
    Duration duration = const Duration(seconds: 3),
  }) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message, style: const TextStyle(color: Colors.white)),
        backgroundColor: backgroundColor,
        duration: duration,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  /// ⚡ Verifica si hay conexión a Internet (básica).
  static Future<bool> hasInternetConnection() async {
    try {
      final result = await InternetAddress.lookup('google.com');
      return result.isNotEmpty && result.first.rawAddress.isNotEmpty;
    } on SocketException {
      return false;
    }
  }

  /// 📦 Muestra un diálogo de confirmación genérico.
  static Future<bool> showConfirmationDialog(
    BuildContext context, {
    required String title,
    required String message,
    String confirmText = "Aceptar",
    String cancelText = "Cancelar",
  }) async {
    final result = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(cancelText.toUpperCase()),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF801E2B),
              foregroundColor: Colors.white,
            ),
            onPressed: () => Navigator.pop(context, true),
            child: Text(confirmText.toUpperCase()),
          ),
        ],
      ),
    );
    return result ?? false;
  }

  /// 📱 Muestra un diálogo de error estandarizado.
  static void showErrorDialog(BuildContext context, String message) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Colors.white,
        title: const Text(
          'Error',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Color(0xFF801E2B),
          ),
        ),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('CERRAR'),
          ),
        ],
      ),
    );
  }
}
