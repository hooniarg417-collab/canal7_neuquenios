import 'package:flutter/material.dart';
import 'screens/splash_screen.dart';
import 'screens/home_screen.dart';
import 'screens/tv_screen.dart';
import 'screens/radio_screen.dart';
import 'screens/news_screen.dart';
import 'screens/community_screen.dart';
import 'screens/settings_screen.dart';
import 'widgets/bottom_nav_bar.dart';
import 'theme/app_theme.dart';
import 'services/audio_locator.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initAudioService();
  runApp(const Canal7App());
}

class Canal7App extends StatefulWidget {
  const Canal7App({super.key});

  @override
  State<Canal7App> createState() => _Canal7AppState();
}

class _Canal7AppState extends State<Canal7App> {
  int _currentIndex = 0;
  bool _showSplash = true;

  final List<Widget> _screens = const [
    HomeScreen(),
    TvScreen(),
    RadioScreen(),
    NewsScreen(),
    CommunityScreen(),
    SettingsScreen(),
  ];

  @override
  void initState() {
    super.initState();
    // Mostrar splash solo por 2,5 s
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) setState(() => _showSplash = false);
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Canal 7 Neuquén',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      home: _showSplash
          ? const SplashScreen()
          : Scaffold(
              body: AnimatedSwitcher(
                duration: const Duration(milliseconds: 400),
                switchInCurve: Curves.easeInOut,
                child: _screens[_currentIndex],
              ),
              bottomNavigationBar: BottomNavBar(
                currentIndex: _currentIndex,
                onTap: (index) => setState(() => _currentIndex = index),
              ),
            ),
    );
  }
}
