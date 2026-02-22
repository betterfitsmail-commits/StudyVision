
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../core/app_logger.dart';
import '../core/constants.dart';
import '../core/dio_client.dart';
import '../models/device_state.dart';
import '../services/protonest_service.dart';
import 'websocket_providers.dart';

/// The remote Protonest service
final protonestServiceProvider = Provider<ProtonestService>((ref) {
  return ProtonestService(
    ref.watch(dioClientProvider),
    ref.watch(appLoggerProvider),
  );
});

/// Stream provider for a specific device's full state (HTTP + WS updates)
final deviceStateProvider = StreamProvider.family<DeviceState?, String>((ref, deviceId) async* {
  final service = ref.watch(protonestServiceProvider);
  
  // 1. Initial Fetch via HTTP
  DeviceState? currentState = await service.getStateDevice(deviceId);
  yield currentState;

  // 2. Listen to WebSocket updates
  // Note: we use .stream to get the raw stream, but watching the provider gives us the AsyncValue stream.
  // We want to listen to the broadcast stream from the service.
  final updates = ref.watch(webSocketServiceProvider).stateUpdates; // Access stream directly

  await for (final update in updates) {
    if (currentState == null) continue;

    // Apply update based on topic
    // Topic format from WS: "volume", "wifi_rssi", etc.
    // We update the specific field in DeviceState.
    
    DeviceState? newState;
    final data = update.data; // DeviceStateField

    switch (update.topic) {
      case AppConstants.topicFwVersion:
        newState = currentState.copyWith(fwVersion: data);
        break;
      case AppConstants.topicWifiRssi:
        newState = currentState.copyWith(wifiRssi: data);
        break;
      case AppConstants.topicVolume:
        newState = currentState.copyWith(volume: data);
        break;
      case AppConstants.topicResponseStyle:
        newState = currentState.copyWith(responseStyle: data);
        break;
      case AppConstants.topicCamFramesize:
        newState = currentState.copyWith(camFramesize: data);
        break;
      case AppConstants.topicCamQuality: // If added in model
         newState = currentState.copyWith(camQuality: data);
         break;
      case AppConstants.topicLastReply:
        // Value is VisionReply, need to cast inside DeviceStateField?
        // Our simplified model uses dynamic value, so it should be fine.
        newState = currentState.copyWith(lastReply: data);
        break;
      case 'find_device':
        newState = currentState.copyWith(findDevice: data);
        break;
      case 'reboot':
        newState = currentState.copyWith(reboot: data);
        break;
      // Add other cases as needed
      default:
        // Handle unknown topics if necessary
    }

    if (newState != null) {
      currentState = newState;
      yield currentState;
    }
  }
});

/// Provider for a specific topic's state
final topicStateProvider = FutureProvider.family<DeviceStateField?, ({String deviceId, String topic})>((ref, arg) async {
  final service = ref.watch(protonestServiceProvider);
  return service.getStateTopic(arg.deviceId, arg.topic);
});

/// Stream history provider
final topicHistoryProvider = FutureProvider.family<List<dynamic>, ({String deviceId, String topic})>((ref, arg) async {
   final service = ref.watch(protonestServiceProvider);
   return service.getStreamTopic(arg.deviceId, arg.topic);
});
