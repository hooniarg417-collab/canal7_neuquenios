import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher.dart';

class NewsScreen extends StatefulWidget {
  const NewsScreen({super.key});

  @override
  State<NewsScreen> createState() => _NewsScreenState();
}

class _NewsScreenState extends State<NewsScreen> {
  late final WebViewController _controller;
  bool _isLoading = true;

  static const String _mainUrl = 'https://www.noticias7.com/';

  @override
  void initState() {
    super.initState();
    _initializeWebView();
  }

  /// 🌐 Inicializa el controlador del WebView
  void _initializeWebView() {
    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setBackgroundColor(const Color(0xFFFFFFFF))
      ..setNavigationDelegate(
        NavigationDelegate(
          onPageStarted: (_) => setState(() => _isLoading = true),
          onPageFinished: (_) => setState(() => _isLoading = false),
          onNavigationRequest: (NavigationRequest request) {
            final uri = Uri.parse(request.url);

            // 🌍 Evita abrir enlaces externos dentro del WebView
            if (!uri.host.contains("noticias7.com")) {
              _launchExternal(uri);
              return NavigationDecision.prevent;
            }
            return NavigationDecision.navigate;
          },
          onWebResourceError: (error) {
            _showErrorSnack("Error al cargar la página (${error.errorCode})");
          },
        ),
      )
      ..loadRequest(Uri.parse(_mainUrl));
  }

  /// 🌍 Abre un enlace externamente
  Future<void> _launchExternal(Uri uri) async {
    try {
      if (await canLaunchUrl(uri)) {
        await launchUrl(uri, mode: LaunchMode.externalApplication);
      } else {
        _showErrorSnack('No se pudo abrir el enlace');
      }
    } catch (e) {
      _showErrorSnack('Error abriendo el navegador');
      debugPrint('❌ Error al lanzar URL: $e');
    }
  }

  /// 💬 Muestra un mensaje flotante de error
  void _showErrorSnack(String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.red.shade400,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  /// 💾 Verifica preferencia del usuario para abrir externamente
  Future<void> _checkPreferenceAndOpen() async {
    final prefs = await SharedPreferences.getInstance();
    final openExternally = prefs.getBool('openExternally') ?? false;
    if (openExternally) await _launchExternal(Uri.parse(_mainUrl));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        elevation: 3,
        backgroundColor: const Color(0xFF6B2FA0),
        centerTitle: true,
        title: const Text(
          'Noticias 7',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            letterSpacing: 1.1,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(
              Icons.open_in_browser_rounded,
              color: Colors.white,
            ),
            tooltip: 'Abrir en navegador',
            onPressed: () => _launchExternal(Uri.parse(_mainUrl)),
          ),
        ],
      ),
      body: Stack(
        children: [
          WebViewWidget(controller: _controller),
          if (_isLoading)
            const Center(
              child: CircularProgressIndicator(color: Color(0xFF6B2FA0)),
            ),
        ],
      ),
    );
  }
}
