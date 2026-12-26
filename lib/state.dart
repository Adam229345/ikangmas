import 'package:flutter/foundation.dart';

/// Demo data only. Everything lives in memory and resets when the app restarts.
class AppState extends ChangeNotifier {
  bool alert = false;
  bool feedDone = false;
  bool malay = false; // Settings screen language (prototype opens on English)
  bool reminders = true;
  int weight = 5;

  static const minWeight = 4;
  static const maxWeight = 6;

  String get oxygen => alert ? '3.8' : '6.2';

  void update(VoidCallback change) {
    change();
    notifyListeners();
  }

  void reset() => update(() {
    alert = false;
    feedDone = false;
    weight = 5;
  });
}

final app = AppState();
