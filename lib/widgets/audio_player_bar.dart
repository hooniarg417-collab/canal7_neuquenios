import 'package:flutter/material.dart';
import 'package:audio_service/audio_service.dart';
import '../services/audio_locator.dart';

/// 🎧 Barra de control de audio global (visible mientras hay reproducción)
class AudioPlayerBar extends StatefulWidget {
  const AudioPlayerBar({super.key});

  @override
  State<AudioPlayerBar> createState() => _AudioPlayerBarState();
}

class _AudioPlayerBarState extends State<AudioPlayerBar>
    with SingleTickerProviderStateMixin {
  late AnimationController _fadeController;

  @override
  void initState() {
    super.initState();
    _fadeController = AnimationController(
      duration: const Duration(milliseconds: 400),
      vsync: this,
    );
  }

  @override
  void dispose() {
    _fadeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<PlaybackState>(
      stream: audioHandler.playbackState,
      builder: (context, snapshot) {
        final state = snapshot.data;
        final playing = state?.playing ?? false;

        if (playing) {
          _fadeController.forward();
        } else {
          _fadeController.reverse();
        }

        return SizeTransition(
          sizeFactor: CurvedAnimation(
            parent: _fadeController,
            curve: Curves.easeInOut,
          ),
          axisAlignment: -1.0,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeOut,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            decoration: BoxDecoration(
              color: Colors.black.withOpacity(0.92),
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(12),
              ),
              boxShadow: const [
                BoxShadow(
                  color: Colors.black54,
                  blurRadius: 10,
                  offset: Offset(0, -2),
                ),
              ],
            ),
            child: Row(
              children: [
                const Icon(Icons.radio, color: Colors.white, size: 26),
                const SizedBox(width: 10),
                Expanded(
                  child: StreamBuilder<MediaItem?>(
                    stream: audioHandler.mediaItem,
                    builder: (context, snap) {
                      final item = snap.data;
                      final title = item?.title ?? 'Radio 7 Neuquén';
                      final artist = item?.artist ?? '97.7 MHz';

                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            title,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 14,
                            ),
                          ),
                          Text(
                            artist,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              color: Colors.white.withOpacity(0.7),
                              fontSize: 12,
                            ),
                          ),
                        ],
                      );
                    },
                  ),
                ),
                const SizedBox(width: 12),
                IconButton(
                  tooltip: playing ? "Pausar" : "Reproducir",
                  icon: Icon(
                    playing
                        ? Icons.pause_circle_filled
                        : Icons.play_circle_fill,
                    color: Colors.white,
                    size: 34,
                  ),
                  onPressed: () =>
                      playing ? audioHandler.pause() : audioHandler.play(),
                ),
                IconButton(
                  tooltip: "Detener",
                  icon: const Icon(
                    Icons.stop_circle,
                    color: Colors.white,
                    size: 30,
                  ),
                  onPressed: () => audioHandler.stop(),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
