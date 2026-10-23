import 'package:flutter/material.dart';

import 'repositories/auth_repository.dart';
import 'services/api_client.dart';
import 'screens/auth_screen.dart';
import 'screens/main_shell.dart';
import 'services/theme_preferences.dart';
import 'theme/app_theme.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const EcoBogotaApp());
}

class EcoBogotaApp extends StatefulWidget {
  const EcoBogotaApp({super.key});

  @override
  State<EcoBogotaApp> createState() => _EcoBogotaAppState();
}

class _EcoBogotaAppState extends State<EcoBogotaApp> {
  bool _darkMode = false;
  bool _themeLoaded = false;

  @override
  void initState() {
    super.initState();
    _loadTheme();
  }

  Future<void> _loadTheme() async {
    final dark = await ThemePreferences.isDarkMode();
    if (!mounted) return;
    setState(() {
      _darkMode = dark;
      _themeLoaded = true;
    });
  }

  void _setDarkMode(bool value) {
    setState(() => _darkMode = value);
  }

  @override
  Widget build(BuildContext context) {
    if (!_themeLoaded) {
      return const MaterialApp(
        home: Scaffold(body: Center(child: CircularProgressIndicator())),
      );
    }

    return MaterialApp(
      title: 'EcoBogotá',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: _darkMode ? ThemeMode.dark : ThemeMode.light,
      home: _AuthGate(
        isDarkMode: _darkMode,
        onThemeChanged: _setDarkMode,
      ),
    );
  }
}

class _AuthGate extends StatefulWidget {
  const _AuthGate({
    required this.isDarkMode,
    required this.onThemeChanged,
  });

  final bool isDarkMode;
  final ValueChanged<bool> onThemeChanged;

  @override
  State<_AuthGate> createState() => _AuthGateState();
}

class _AuthGateState extends State<_AuthGate> {
  late final AuthRepository _auth;
  bool _checking = true;
  bool _loggedIn = false;

  @override
  void initState() {
    super.initState();
    _auth = AuthRepository();
    ApiClient.instance.onUnauthorized = () async {
      if (!mounted) return;
      setState(() => _loggedIn = false);
    };
    _checkSession();
  }

  Future<void> _checkSession() async {
    final loggedIn = await _auth.validateSession();
    if (!mounted) return;
    setState(() {
      _checking = false;
      _loggedIn = loggedIn;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_checking) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }
    if (_loggedIn) {
      return MainShell(
        auth: _auth,
        isDarkMode: widget.isDarkMode,
        onThemeChanged: widget.onThemeChanged,
        onLogout: () => setState(() => _loggedIn = false),
      );
    }
    return AuthScreen(
      auth: _auth,
      onSuccess: () => setState(() => _loggedIn = true),
    );
  }
}
