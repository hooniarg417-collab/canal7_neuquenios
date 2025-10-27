import 'package:audio_service/audio_service.dart';
import 'package:just_audio/just_audio.dart';
import 'package:flutter/foundation.dart';

/// 🔊 Handler global accesible desde toda la app.
late final AudioHandler audioHandler;

/// 🔧 Inicializa el servicio de audio antes del runApp()
Future<void> initAudioService() async {
  audioHandler = await AudioService.init(
    builder: () => BackgroundAudioHandler(),
    config: AudioServiceConfig(
      androidNotificationChannelId: 'com.canal7neuquen.radio',
      androidNotificationChannelName: 'Radio Canal 7 Neuquén',
      androidNotificationOngoing: true,
      androidStopForegroundOnPause: false,
      androidNotificationIcon: 'mipmap/ic_canal7',
      preloadArtwork: true,
    ),
  );
}

/// 🎧 Clase que gestiona el audio de fondo (streaming en vivo)
class BackgroundAudioHandler extends BaseAudioHandler {
  final AudioPlayer _player = AudioPlayer();

  BackgroundAudioHandler() {
    _listenToPlaybackEvents();
  }

  /// Reproduce un stream remoto (por ejemplo, una radio online)
  Future<void> playStream(String url) async {
    try {
      await _player.setUrl(url);
      await _player.play();
      mediaItem.add(
        MediaItem(
          id: url,
          title: "Radio Canal 7 Neuquén",
          artist: "97.7 MHz",
          artUri: Uri.parse(
            "https://www.canal7neuquen.com/wp-content/uploads/2024/10/logo.png",
          ),
        ),
      );
    } catch (e) {
      debugPrint("⚠️ Error al reproducir el stream: $e");
    }
  }

  /// Detiene la reproducción actual
  @override
  Future<void> stop() async {
    await _player.stop();
    playbackState.add(playbackState.value.copyWith(playing: false));
  }

  /// 🔁 Escucha los cambios de estado del reproductor y sincroniza con AudioService
  void _listenToPlaybackEvents() {
    _player.playbackEventStream.listen((event) {
      final playing = _player.playing;
      final processingState = const {
        ProcessingState.idle: AudioProcessingState.idle,
        ProcessingState.loading: AudioProcessingState.loading,
        ProcessingState.buffering: AudioProcessingState.buffering,
        ProcessingState.ready: AudioProcessingState.ready,
        ProcessingState.completed: AudioProcessingState.completed,
      }[_player.processingState]!;

      playbackState.add(
        PlaybackState(
          controls: [
            if (playing) MediaControl.pause else MediaControl.play,
            MediaControl.stop,
          ],
          androidCompactActionIndices: const [0, 1],
          playing: playing,
          processingState: processingState,
          systemActions: const {
            MediaAction.play,
            MediaAction.pause,
            MediaAction.stop,
          },
          updatePosition: _player.position,
          speed: _player.speed,
          bufferedPosition: _player.bufferedPosition,
        ),
      );
    });
  }

  // Métodos estándar de control
  @override
  Future<void> play() async => _player.play();

  @override
  Future<void> pause() async => _player.pause();

  @override
  Future<void> seek(Duration position) async => _player.seek(position);
}
