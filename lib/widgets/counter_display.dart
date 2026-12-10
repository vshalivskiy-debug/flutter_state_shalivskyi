// ignore: deprecated_member_use
import 'package:flutter/material.dart';

class CounterDisplay extends StatelessWidget {
  final int value;

  const CounterDisplay({
    super.key,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    debugPrint('BUILD: CounterDisplay');

    return Text(
      '$value',
      style: const TextStyle(
        fontSize: 80,
        fontWeight: FontWeight.bold,
        color: Colors.blue,
      ),
    );
  }
}