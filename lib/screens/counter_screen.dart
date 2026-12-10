// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import '../models/history_entry.dart';
import 'history_screen.dart';

class CounterScreen extends StatefulWidget {
  final int counter;
  final List<HistoryEntry> history;
  final void Function(int, String) onChangeCounter;
  final VoidCallback onClearHistory;

  const CounterScreen({
    super.key,
    required this.counter,
    required this.history,
    required this.onChangeCounter,
    required this.onClearHistory,
  });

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

    widget.onChangeCounter(value, action);
  }

  Future<void> openHistory() async {
    final cleared = await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (context) => HistoryScreen(
          history: List.unmodifiable(widget.history),
        ),
      ),
    );

    if (!mounted) return;

    if (cleared == true) {
      widget.onClearHistory();
    }
  }

  @override
  Widget build(BuildContext context) {
    debugPrint('BUILD: CounterScreen');

    return Scaffold(
      
       appBar: AppBar(
  backgroundColor: Colors.blue,
  foregroundColor: Colors.white,
  title: const Text('Лічильник'),
  actions: [
    IconButton(
      onPressed: openHistory,
      icon: Badge(
        label: Text('${widget.history.length}'),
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
              '${widget.counter}',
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
                      widget.counter - step,
                      'Зменшення',
                    );
                  },
                  child: const Text('-'),
                ),
                const SizedBox(width: 20),
                FilledButton(
                  onPressed: () {
                    changeCounter(
                      widget.counter + step,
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