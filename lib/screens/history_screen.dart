// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import '../state/counter_scope.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    debugPrint('BUILD: HistoryScreen');

    final state = CounterScope.of(context);
    final history = state.history;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Історія змін'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        actions: [
          Badge(
            label: Text('${history.length}'),
            child: const Icon(Icons.history),
          ),
          const SizedBox(width: 20),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: history.isEmpty
                ? const Center(
                    child: Text('Історія порожня'),
                  )
                : ListView.builder(
                    itemCount: history.length,
                    itemBuilder: (context, index) {
                      final entry = history[index];

                      return Card(
                        margin: const EdgeInsets.all(8),
                        child: ListTile(
                          leading: const Icon(Icons.history),
                          title: Text(entry.action),
                          subtitle: Text(
                            entry.time.toString().substring(0, 19),
                          ),
                          trailing: Text(
                            '${entry.before} → ${entry.after}',
                            style: const TextStyle(
                              fontSize: 18,
                            ),
                          ),
                        ),
                      );
                    },
                  ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: FilledButton.icon(
              onPressed: history.isEmpty
                  ? null
                  : () {
                      state.clearHistory();
                    },
              icon: const Icon(Icons.delete),
              label: const Text('Очистити історію'),
            ),
          ),
        ],
      ),
    );
  }
}