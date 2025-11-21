import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'game_state.dart';
import 'pages/game_page.dart';
import 'pages/settings_page.dart';

void main() {
  runApp(const ClickerApp());
}

class ClickerApp extends StatelessWidget {
  const ClickerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => GameState(),
      child: MaterialApp(
        title: 'TP Flutter Clicker',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          useMaterial3: true,
          colorSchemeSeed: Colors.blue,
        ),
        initialRoute: '/game',
        routes: {
          '/game': (context) => const GamePage(),
          '/settings': (context) => const SettingsPage(),
        },
      ),
    );
  }
}
