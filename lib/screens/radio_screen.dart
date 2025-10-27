import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:url_launcher/url_launcher.dart';

class RadioScreen extends StatefulWidget {
  const RadioScreen({super.key});

  @override
  State<RadioScreen> createState() => _RadioScreenState();
}

class _RadioScreenState extends State<RadioScreen> {
  late final WebViewController _controller;
  bool _isLoading = true;

  static const String _radioUrl = 'https://www.radio7neuquen.com.ar/';

  @override
  void initState() {
    super.initState();
    _initializeWebView();
  }

  /// 🌐 Configura e inicializa el WebViewController
  void _initializeWebView() {
    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setBackgroundColor(const Color(0xFF333333))
      ..setNavigationDelegate(
        NavigationDelegate(
          onPageStarted: (_) => setState(() => _isLoading = true),
          onPageFinished: (_) => setState(() => _isLoading = false),
          onWebResourceError: (error) {
            debugPrint('❌ Error al cargar la radio: ${error.description}');
            _showErrorSnack('Error al cargar la página: ${error.description}');
          },
          onNavigationRequest: (NavigationRequest request) {
            // 🌍 Si el usuario toca un enlace externo, abrir fuera del WebView
            final uri = Uri.parse(request.url);
            if (!uri.host.contains("radio7neuquen.com.ar")) {
              _launchExternal(uri);
              return NavigationDecision.prevent;
            }
            return NavigationDecision.navigate;
          },
        ),
      )
      ..loadRequest(Uri.parse(_radioUrl));
  }

  /// 🚀 Abre enlaces externos (WhatsApp, redes, etc.)
  Future<void> _launchExternal(Uri uri) async {
    try {
      if (await canLaunchUrl(uri)) {
        await launchUrl(uri, mode: LaunchMode.externalApplication);
      } else {
        _showErrorSnack('No se pudo abrir el enlace externo.');
      }
    } catch (e) {
      debugPrint('Error al abrir enlace: $e');
      _showErrorSnack('Error al abrir el enlace externo.');
    }
  }

  /// ⚠️ Muestra mensajes de error de forma segura
  void _showErrorSnack(String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.redAccent,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    Theme.of(context);
    return Scaffold(
      backgroundColor: const Color(0xFF333333),
      appBar: AppBar(
        backgroundColor: const Color(0xFF333333),
        title: const Text(
          'Radio 7 - 97.7 MHz',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh_rounded, color: Colors.white),
            tooltip: 'Recargar página',
            onPressed: () async {
              setState(() => _isLoading = true);
              await _controller.reload();
            },
          ),
          IconButton(
            icon: const Icon(
              Icons.open_in_browser_rounded,
              color: Colors.white,
            ),
            tooltip: 'Abrir en navegador',
            onPressed: () => _launchExternal(Uri.parse(_radioUrl)),
          ),
        ],
      ),
      body: Stack(
        children: [
          WebViewWidget(controller: _controller),
          if (_isLoading)
            const Center(
              child: CircularProgressIndicator(
                color: Colors.white,
                strokeWidth: 3,
              ),
            ),
        ],
      ),
    );
  }
}
