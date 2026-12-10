import 'package:flutter/foundation.dart';
import '../models/history_entry.dart';

class CounterState extends ChangeNotifier {
  int counter = 0;
  int step = 1;

  final List<HistoryEntry> history = [];

  void changeCounter(int value, String action) {
    if (value < 0 || value == counter) return;

    history.insert(
      0,
      HistoryEntry(
        time: DateTime.now(),
        action: action,
        before: counter,
        after: value,
      ),
    );

    counter = value;
    notifyListeners();
  }

  void changeStep(int value) {
    step = value;
    notifyListeners();
  }

  void clearHistory() {
    history.clear();
    notifyListeners();
  }
}