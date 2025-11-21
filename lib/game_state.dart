import 'dart:async';

import 'package:flutter/foundation.dart';

import 'models/upgrade.dart';

class GameState extends ChangeNotifier {
  int _score = 0;
  String _playerName = 'Joueur';
  bool _turboMode = false;

  final List<Upgrade> _upgrades = [
    Upgrade(
      id: 'basic_machine',
      name: 'Machine basique',
      baseCost: 10,
      clicksPerInterval: 1,
      intervalSeconds: 10,
    ),
    Upgrade(
      id: 'faster_machine',
      name: 'Machine rapide',
      baseCost: 50,
      clicksPerInterval: 1,
      intervalSeconds: 3,
    ),
    Upgrade(
      id: 'mega_machine',
      name: 'Mega machine',
      baseCost: 200,
      clicksPerInterval: 5,
      intervalSeconds: 5,
    ),
  ];

  Timer? _timer;

  GameState() {
    _startAutoClickTimer();
  }

  int get score => _score;
  String get playerName => _playerName;
  bool get turboMode => _turboMode;
  List<Upgrade> get upgrades => List.unmodifiable(_upgrades);

  void _startAutoClickTimer() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      _applyAutoClicks();
    });
  }

  void _applyAutoClicks() {
    double clicksPerSecond = 0;
    for (final up in _upgrades) {
      clicksPerSecond += up.clicksPerSecond * up.count;
    }

    if (_turboMode) {
      clicksPerSecond *= 2;
    }

    final added = clicksPerSecond.floor();
    if (added > 0) {
      _score += added;
      notifyListeners();
    }
  }

  void manualClick() {
    _score += _turboMode ? 2 : 1;
    notifyListeners();
  }

  void buyUpgrade(Upgrade upgrade) {
    final cost = upgrade.currentCost();
    if (_score >= cost) {
      _score -= cost;
      upgrade.count++;
      notifyListeners();
    }
  }

  void setPlayerName(String name) {
    _playerName = name.isEmpty ? 'Joueur' : name;
    notifyListeners();
  }

  void setTurboMode(bool value) {
    _turboMode = value;
    notifyListeners();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
}
