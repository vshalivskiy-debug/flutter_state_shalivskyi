// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import '../state/counter_scope.dart';
import 'history_screen.dart';

class CounterScreen extends StatefulWidget {
  const CounterScreen({super.key});

  @override
  State<CounterScreen> createState() =>
      _CounterScreenState();
}

class _CounterScreenState extends State<CounterScreen> {
  int step = 1;

  void changeCounter(int value, String action) {
    if (value < 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Значення не може бути від’ємним',
          ),
        ),
      );
      return;
    }

    CounterScope.of(context).changeCounter(value, action);
  }

  void openHistory() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const HistoryScreen(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    debugPrint('BUILD: CounterScreen');

    final state = CounterScope.of(context);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        title: const Text('Лічильник'),
        actions: [
          IconButton(
            onPressed: openHistory,
            icon: Badge(
              label: Text('${state.history.length}'),
              child: const Icon(Icons.history),
            ),
          ),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Поточне значення',
              style: TextStyle(fontSize: 24),
            ),
            Text(
              '${state.counter}',
              style: const TextStyle(
                fontSize: 80,
                fontWeight: FontWeight.bold,
                color: Colors.blue,
              ),
            ),
            const SizedBox(height: 20),
            const Text('Оберіть крок:'),
            const SizedBox(height: 10),
            SegmentedButton<int>(
              segments: const [
                ButtonSegment(
                  value: 1,
                  label: Text('1'),
                ),
                ButtonSegment(
                  value: 5,
                  label: Text('5'),
                ),
                ButtonSegment(
                  value: 10,
                  label: Text('10'),
                ),
              ],
              selected: {step},
              onSelectionChanged: (values) {
                setState(() {
                  step = values.first;
                });
              },
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                FilledButton(
                  onPressed: () {
                    changeCounter(
                      state.counter - step,
                      'Зменшення',
                    );
                  },
                  child: const Text('-'),
                ),
                const SizedBox(width: 20),
                FilledButton(
                  onPressed: () {
                    changeCounter(
                      state.counter + step,
                      'Збільшення',
                    );
                  },
                  child: const Text('+'),
                ),
              ],
            ),
            const SizedBox(height: 15),
            OutlinedButton(
              onPressed: () {
                changeCounter(0, 'Скидання');
              },
              child: const Text('Скинути'),
            ),
            const SizedBox(height: 15),
            ElevatedButton.icon(
              onPressed: openHistory,
              icon: const Icon(Icons.history),
              label: const Text('Переглянути історію'),
            ),
          ],
        ),
      ),
    );
  }
}