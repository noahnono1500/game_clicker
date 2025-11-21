import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../game_state.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final gameState = context.watch<GameState>();
    final nameController = TextEditingController(text: gameState.playerName);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Options'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Profil joueur',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: nameController,
              decoration: const InputDecoration(
                labelText: 'Nom / pseudo',
                border: OutlineInputBorder(),
              ),
              onSubmitted: (value) {
                gameState.setPlayerName(value);
              },
            ),
            const SizedBox(height: 8),
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Nom actuel : ${gameState.playerName}',
                style: const TextStyle(fontSize: 12),
              ),
            ),
            const SizedBox(height: 24),
            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Options de jeu',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 12),
            SwitchListTile(
              title: const Text('Mode turbo (x2 clics)'),
              subtitle: const Text(
                  'Double les points gagnés par clic et par machines'),
              value: gameState.turboMode,
              onChanged: (value) {
                gameState.setTurboMode(value);
              },
            ),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              onPressed: () {
                Navigator.pushReplacementNamed(context, '/game');
              },
              icon: const Icon(Icons.play_arrow),
              label: const Text('Retour au jeu'),
            ),
          ],
        ),
      ),
    );
  }
}
