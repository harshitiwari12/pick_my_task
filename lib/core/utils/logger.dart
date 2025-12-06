void logDebug(String tag, String message) {
  // Lightweight logger; replace with more robust solution if needed
  final time = DateTime.now().toIso8601String();
  // ignore: avoid_print
  print("[$time] [$tag] $message");
}
