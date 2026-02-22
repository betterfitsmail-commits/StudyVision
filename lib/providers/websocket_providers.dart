import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../core/app_logger.dart';
import '../services/websocket_service.dart';
import 'protonest_providers.dart';

final webSocketServiceProvider = Provider<WebSocketService>((ref) {
  return WebSocketService(
    ref.watch(protonestServiceProvider),
    ref.watch(appLoggerProvider),
  );
});

final wsConnectionStatusProvider = StreamProvider<bool>((ref) {
  final service = ref.watch(webSocketServiceProvider);
  return service.connectionStatus;
});

final wsStateUpdatesProvider = StreamProvider<({String topic, dynamic data})>((ref) {
  final service = ref.watch(webSocketServiceProvider);
  return service.stateUpdates;
});

final wsStreamUpdatesProvider = StreamProvider<dynamic>((ref) { // Using dynamic as VisionReply might change
  final service = ref.watch(webSocketServiceProvider);
  return service.streamUpdates;
});
