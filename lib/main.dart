// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'screens/counter_screen.dart';
import 'models/history_entry.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  int counter = 0;
  final List<HistoryEntry> history = [];

  void changeCounter(int value, String action) {
    if (value < 0 || value == counter) return;

    setState(() {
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
    });
  }

  void clearHistory() {
    setState(() {
      history.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Лічильник з історією',
      theme: ThemeData(
        colorSchemeSeed: Colors.blue,
        useMaterial3: true,
      ),
      home: CounterScreen(
        counter: counter,
        history: history,
        onChangeCounter: changeCounter,
        onClearHistory: clearHistory,
      ),
    );
  }
}