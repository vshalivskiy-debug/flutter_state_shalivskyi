// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'screens/counter_screen.dart';
import 'state/counter_state.dart';
import 'state/counter_scope.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  final CounterState counterState = CounterState();

  @override
  void dispose() {
    counterState.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return CounterScope(
      notifier: counterState,
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Лічильник з історією',
        theme: ThemeData(
          colorSchemeSeed: Colors.blue,
          useMaterial3: true,
        ),
        home: const CounterScreen(),
      ),
    );
  }
}