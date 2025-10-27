import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:package_info_plus/package_info_plus.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _openExternally = false;
  String _appVersion = '...';

  @override
  void initState() {
    super.initState();
    _loadSettings();
  }

  /// 🔧 Carga la preferencia y la versión de la app
  Future<void> _loadSettings() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final info = await PackageInfo.fromPlatform();
      if (!mounted) return;
      setState(() {
        _openExternally = prefs.getBool('openExternally') ?? false;
        _appVersion = '${info.version}+${info.buildNumber}';
      });
    } catch (e) {
      debugPrint('⚠️ Error cargando preferencias: $e');
    }
  }

  /// 💾 Guarda el valor actualizado de la preferencia
  Future<void> _toggleExternal(bool value) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool('openExternally', value);
      if (mounted) {
        setState(() => _openExternally = value);
      }
    } catch (e) {
      debugPrint('⚠️ Error guardando preferencia: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    Theme.of(context);

    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        elevation: 2,
        centerTitle: true,
        title: const Text(
          'Configuraciones',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            letterSpacing: 1.1,
          ),
        ),
        backgroundColor: const Color(0xFF6B2FA0),
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        children: [
          // 🧭 Preferencia principal
          Card(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            child: SwitchListTile(
              title: const Text(
                'Abrir enlaces web en navegador externo',
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
              subtitle: const Text(
                'Si está desactivado, las webs se abrirán dentro de la app.',
              ),
              activeColor: const Color(0xFF6B2FA0),
              value: _openExternally,
              onChanged: _toggleExternal,
            ),
          ),

          const SizedBox(height: 20),
          const Divider(thickness: 1.2),

          // ℹ️ Información de la app
          ListTile(
            leading: const Icon(Icons.info_outline, color: Colors.grey),
            title: const Text('Versión de la app'),
            subtitle: Text('Canal 7 Neuquén v$_appVersion'),
          ),

          const ListTile(
            leading: Icon(Icons.copyright_outlined, color: Colors.grey),
            title: Text('Desarrollado por Tomás Infante'),
            subtitle: Text('© Canal 7 Neuquén 2025'),
          ),

          const SizedBox(height: 8),
          const Center(
            child: Text(
              'Gracias por usar nuestra aplicación 💜',
              style: TextStyle(color: Colors.grey, fontStyle: FontStyle.italic),
            ),
          ),
        ],
      ),
    );
  }
}
