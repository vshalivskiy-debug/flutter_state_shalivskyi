import 'package:material_ui/material_ui.dart';
import '../models/history_entry.dart';
import 'history_screen.dart';
import '../state/counter_state.dart';
class CounterScreen extends StatefulWidget {
  const CounterScreen({super.key});

  @override
  State<CounterScreen> createState() =>
      _CounterScreenState();
}

class _CounterScreenState extends State<CounterScreen> {
 final CounterState state = CounterState();

int get counter => state.counter;
int get step => state.step;
List<HistoryEntry> get history => state.history;

  void changeCounter(int value, String action) {
    if (value < 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Значення не може бути від’ємним!',
          ),
        ),
      );
      return;
    }

        setState(() {
      state.changeCounter(value, action);
    });
  }

  Future<void> openHistory() async {
    final cleared = await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (context) => HistoryScreen(
          history: List.unmodifiable(history),
        ),
      ),
    );

    if (!mounted) return;

    if (cleared == true) {
      setState(() {
       state.clearHistory();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Лічильник'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            onPressed: openHistory,
            icon: Badge(
              label: Text('${history.length}'),
              child: const Icon(Icons.history),
            ),
          ),
          const SizedBox(width: 12),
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
              '$counter',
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
                 state.changeStep(values.first);
                });
              },
            ),
            const SizedBox(height: 30),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                FilledButton(
                  onPressed: () {
                    changeCounter(
                      counter - step,
                      'Зменшення',
                    );
                  },
                  child: const Text('−'),
                ),
                const SizedBox(width: 12),
                FilledButton(
                  onPressed: () {
                    changeCounter(
                      counter + step,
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

