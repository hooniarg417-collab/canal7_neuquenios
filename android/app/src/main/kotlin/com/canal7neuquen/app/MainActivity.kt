package com.canal7neuquen.app

import com.ryanheise.audioservice.AudioServiceActivity

/**
 * Actividad principal de la app Canal 7 Neuquén.
 * 
 * Se extiende de AudioServiceActivity (en lugar de FlutterActivity)
 * para permitir el control completo de reproducción de audio en 
 * segundo plano con notificaciones persistentes.
 *
 * Esta clase no necesita más código: Flutter inicializa el engine
 * automáticamente al ejecutar el método main() en Dart.
 */
class MainActivity : AudioServiceActivity()
