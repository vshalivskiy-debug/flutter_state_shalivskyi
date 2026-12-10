class HistoryEntry {
  final DateTime time;
  final String action;
  final int before;
  final int after;

  const HistoryEntry({
    required this.time,
    required this.action,
    required this.before,
    required this.after,
  });
}