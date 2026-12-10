import 'package:flutter/widgets.dart';
import 'counter_state.dart';

class CounterScope extends InheritedNotifier<CounterState> {
  const CounterScope({
    super.key,
    required CounterState notifier,
    required super.child,
  }) : super(notifier: notifier);

  static CounterState of(BuildContext context) {
    final scope = context
        .dependOnInheritedWidgetOfExactType<CounterScope>();

    assert(scope != null, 'CounterScope not found');

    return scope!.notifier!;
  }
}