// lib/core/app_logger.dart
// Lightweight in-app ring-buffer logger with export.

import 'dart:collection';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class LogEntry {
  final DateTime timestamp;
  final String level;
  final String message;

  LogEntry({required this.level, required this.message})
      : timestamp = DateTime.now();

  @override
  String toString() =>
      '[${timestamp.toIso8601String()}] $level: $message';
}

final appLoggerProvider = Provider<AppLogger>((ref) {
  return AppLogger.instance;
});

class AppLogger {
  AppLogger._();

  static final AppLogger instance = AppLogger._();

  static const int _maxEntries = 200;
  final Queue<LogEntry> _buffer = Queue<LogEntry>();

  List<LogEntry> get entries => _buffer.toList();

  void _add(String level, String message) {
    if (_buffer.length >= _maxEntries) {
      _buffer.removeFirst();
    }
    _buffer.add(LogEntry(level: level, message: message));
  }

  void info(String message) => _add('INFO', message);
  void warn(String message) => _add('WARN', message);
  void error(String message) => _add('ERROR', message);
  void debug(String message) => _add('DEBUG', message);

  String export() => _buffer.map((e) => e.toString()).join('\n');

  void clear() => _buffer.clear();
}

