import 'package:flutter/material.dart';

/// 🌐 URLs principales del ecosistema Canal 7 Neuquén
class AppUrls {
  static const String canal7Tv =
      "https://stream.arcast.com.ar/c7nq/ngrp:c7nq_all/playlist.m3u8";
  static const String radio7 = "https://server.laradio.online:7016/stream";
  static const String noticias7 = "https://www.noticias7.com/";
  static const String radio7Web = "https://www.radio7neuquen.com.ar/";
}

/// 🖼️ Rutas de imágenes y assets comunes
class AppAssets {
  static const String logoCanal7 = "assets/images/canal7.png";
  static const String logoRadio7 = "assets/images/radio7.png";
  static const String splashBackground = "assets/images/splash_bg.png";
}

/// 🎨 Paleta de colores institucional
class AppColors {
  static const Color bordo = Color(0xFF801E2B);
  static const Color dorado = Color(0xFFD4AF37);
  static const Color fondoOscuro = Color(0xFF121212);
  static const Color fondoClaro = Color(0xFFF9F9F9);
  static const Color textoClaro = Colors.white;
  static const Color textoOscuro = Colors.black87;
  static const Color grisMedio = Colors.grey;
}

/// ⚙️ Configuraciones generales de la app
class AppConfig {
  static const String appName = "Canal 7 Neuquén";
  static const String radioNombre = "Radio 7 - 97.7 MHz";
  static const String version = "1.0.0";
  static const String developer = "Desarrollado por Tomás Infante";
  static const Duration splashDuration = Duration(seconds: 3);
}

/// 🔔 Notificaciones y audio service
class AudioConfig {
  static const String androidChannelId = "com.canal7neuquen.radio";
  static const String androidChannelName = "Radio Canal 7 Neuquén";
  static const String androidNotificationIcon = "mipmap/ic_canal7";
}

/// 📱 Rutas de navegación
class AppRoutes {
  static const String home = '/home';
  static const String tv = '/tv';
  static const String radio = '/radio';
  static const String news = '/news';
  static const String community = '/community';
  static const String settings = '/settings';
}
