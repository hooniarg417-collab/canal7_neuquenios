import 'package:audio_service/audio_service.dart';
import 'audio_background_service.dart';

/// Handler global para toda la app.
late final AudioHandler audioHandler;

/// Inicializa el servicio de audio (solo una vez antes de runApp()).
Future<void> initAudioService() async {
  audioHandler = await AudioService.init(
    builder: () => BackgroundAudioHandler(),
    config: AudioServiceConfig(
      androidNotificationChannelId: 'canal7_audio_channel',
      androidNotificationChannelName: 'Reproducción Canal 7',
      androidNotificationOngoing: false, // 🔧 CAMBIADO: evita el conflicto
      androidStopForegroundOnPause: true, // 🔧 coherente con lo anterior
      androidNotificationIcon: 'mipmap/ic_launcher',
    ),
  );
}
