import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:video_player/video_player.dart';
import 'package:chewie/chewie.dart';

class TvScreen extends StatefulWidget {
  const TvScreen({super.key});

  @override
  State<TvScreen> createState() => _TvScreenState();
}

class _TvScreenState extends State<TvScreen> with WidgetsBindingObserver {
  late VideoPlayerController _videoController;
  ChewieController? _chewieController;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _initializePlayer();
  }

  Future<void> _initializePlayer() async {
    _videoController = VideoPlayerController.networkUrl(
      Uri.parse(
        'https://stream.arcast.com.ar/c7nq/ngrp:c7nq_all/playlist.m3u8',
      ),
    );

    try {
      await _videoController.initialize();
      _chewieController = ChewieController(
        videoPlayerController: _videoController,
        autoPlay: true,
        looping: true,
        allowFullScreen: true,
        allowPlaybackSpeedChanging: false,
        materialProgressColors: ChewieProgressColors(
          handleColor: Colors.white,
          playedColor: Colors.white,
          backgroundColor: Colors.white24,
          bufferedColor: Colors.white38,
        ),
        aspectRatio: _videoController.value.aspectRatio == 0
            ? 16 / 9
            : _videoController.value.aspectRatio,
      );

      if (mounted) setState(() {});
    } catch (e) {
      debugPrint('⚠️ Error al inicializar el video: $e');
    }
  }

  // Cuando cambia el tamaño/orientación, ajustamos la UI del sistema:
  @override
  void didChangeMetrics() {
    final size =
        WidgetsBinding.instance.platformDispatcher.views.first.physicalSize /
        WidgetsBinding.instance.platformDispatcher.views.first.devicePixelRatio;

    final isLandscape = size.width > size.height;

    if (isLandscape) {
      // Usuario rotó a paisaje -> ocultamos UI (sensación de fullscreen)
      SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
    } else {
      // Usuario vuelve a retrato -> UI normal
      SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
    }
    super.didChangeMetrics();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _videoController.dispose();
    _chewieController?.dispose();
    // Restaurar UI normal por las dudas
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        title: const Text('Canal 7 en vivo'),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Center(
          child:
              (_chewieController != null &&
                  _chewieController!.videoPlayerController.value.isInitialized)
              ? AspectRatio(
                  aspectRatio: _videoController.value.aspectRatio == 0
                      ? 16 / 9
                      : _videoController.value.aspectRatio,
                  child: Chewie(controller: _chewieController!),
                )
              : const CircularProgressIndicator(color: Colors.white),
        ),
      ),
    );
  }
}
