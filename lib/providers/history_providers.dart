import 'dart:async';
import 'dart:convert';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/device_state.dart';
import '../core/constants.dart';
import 'device_providers.dart';
import 'protonest_providers.dart';
import 'websocket_providers.dart';

/// Filter for history time range
enum HistoryFilter { lastHour, last24h, last7d, custom }

final historyFilterProvider = StateProvider<HistoryFilter>((ref) {
  return HistoryFilter.last24h;
});

final historyPageProvider = StateProvider<int>((ref) => 0);

final visionRepliesProvider = StreamProvider.autoDispose<List<VisionReply>>((ref) async* {
  final deviceId = ref.watch(selectedDeviceIdProvider);
  if (deviceId == null) {
    yield [];
    return;
  }

  final filter = ref.watch(historyFilterProvider);
  final page = ref.watch(historyPageProvider);
  final service = ref.read(protonestServiceProvider);

  // 1. Initial Fetch
  final now = DateTime.now();
  late DateTime start;
  switch (filter) {
    case HistoryFilter.lastHour:
      start = now.subtract(const Duration(hours: 1));
      break;
    case HistoryFilter.last24h:
      start = now.subtract(const Duration(hours: 24));
      break;
    case HistoryFilter.last7d:
      start = now.subtract(const Duration(days: 7));
      break;
    case HistoryFilter.custom:
      start = now.subtract(const Duration(days: 30));
      break;
  }

  List<VisionReply> currentList = [];

  try {
    final rawList = await service.getStreamTopic(
      deviceId,
      AppConstants.topicVisionReply,
      start: start,
      end: now,
      limit: AppConstants.defaultPageSize,
    );

    currentList = rawList.map((item) {
       if (item is Map<String, dynamic>) {
         // item has 'payload' which is a JSON string
         final payloadStr = item['payload'];
         if (payloadStr is String) {
           try {
             final payloadMap = jsonDecode(payloadStr);
             if (payloadMap is Map<String, dynamic>) {
               return VisionReply.fromJson(payloadMap);
             }
           } catch (e) {
             // ignore parse error
           }
         }
       }
       return null;
    }).whereType<VisionReply>().toList();
    
    yield currentList;

  } catch (e) {
    yield [];
    return;
  }

  // 2. Listen to WebSocket updates
  final updates = ref.watch(wsStreamUpdatesProvider.stream);
  
  await for (final update in updates) {
    if (update is VisionReply) {
       // Prepend new reply
       currentList = [update, ...currentList];
       yield currentList;
    }
  }
});
