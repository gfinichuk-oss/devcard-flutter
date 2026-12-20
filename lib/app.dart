import 'package:material_ui/material_ui.dart';

import 'screens/home_screen.dart';

/// Кореневий віджет. Тут зберігається стан теми (світла/темна).
class DevCardApp extends StatefulWidget {
  const DevCardApp({super.key});

  @override
  State<DevCardApp> createState() => _DevCardAppState();
}

class _DevCardAppState extends State<DevCardApp> {
  ThemeMode _themeMode = ThemeMode.light;

  bool get _isDark => _themeMode == ThemeMode.dark;

  void _toggleTheme() {
    setState(() {
      _themeMode = _isDark ? ThemeMode.light : ThemeMode.dark;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Візитівка розробника',
      debugShowCheckedModeBanner: false,
      themeMode: _themeMode,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        useMaterial3: true,
      ),
      darkTheme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.teal,
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
      ),
      home: HomeScreen(isDark: _isDark, onToggleTheme: _toggleTheme),
    );
  }
}
