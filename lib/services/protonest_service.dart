import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

import '../core/app_logger.dart';
import '../core/dio_client.dart';
import '../models/device_state.dart';

class ProtonestService {
  final DioClient _dioClient;
  final AppLogger _logger;

  ProtonestService(this._dioClient, this._logger);

  /// Fetch full device state and parse into DeviceState model
  Future<DeviceState?> getStateDevice(String deviceId) async {
    try {
      final response = await _dioClient.dio.post(
        '/protonest/stateDevice',
        data: {'deviceId': deviceId},
      );

      if (response.statusCode == 200) {
        final data = response.data['data'];
        if (data is List) {
          return _parseDeviceStateList(data);
        }
      }
      return null;
    } catch (e) {
      _logger.error('Error getting device state: $e');
      return null;
    }
  }

  /// Get state for a single topic
  Future<DeviceStateField?> getStateTopic(String deviceId, String topic) async {
    try {
      final response = await _dioClient.dio.post(
        '/protonest/stateTopic',
        data: {'deviceId': deviceId, 'topic': topic},
      );

      if (response.statusCode == 200 && response.data['data'] != null) {
        return _parseTopicData(response.data['data']);
      }
      return null;
    } catch (e) {
      _logger.error('Error getting topic state: $topic - $e');
      return null;
    }
  }

  /// Update state (optimistic updates should be handled by caller)
  Future<bool> updateState(
    String deviceId,
    String topic,
    dynamic payload,
  ) async {
    try {
      // Protonest expects payload to be an object, usually { "value": ... }
      final effectivePayload = payload is Map ? payload : {'value': payload};

      final response = await _dioClient.dio.post(
        '/protonest/updateState',
        data: {
          'deviceId': deviceId,
          'topic': topic,
          'payload': effectivePayload,
        },
      );
      return response.statusCode == 200;
    } catch (e) {
      _logger.error('Error updating state: $topic - $e');
      return false;
    }
  }

  /// Get WebSocket token
  Future<String?> getWsToken() async {
    try {
      final response = await _dioClient.dio.get('/protonest/wsToken');
      if (response.statusCode == 200) {
        return response.data['wsToken'] as String?;
      }
      return null;
    } catch (e) {
      _logger.error('Error getting WS token: $e');
      return null;
    }
  }

  /// Get historical stream data
  Future<List<dynamic>> getStreamTopic(
    String deviceId,
    String topic, {
    DateTime? start,
    DateTime? end,
    int limit = 50,
  }) async {
    try {
      final now = DateTime.now().toUtc();
      final startTime = start ?? now.subtract(const Duration(days: 30));
      final endTime = end ?? now;

      // Helper to format as YYYY-MM-DDTHH:mm:ssZ (strict ISO)
      String formatIso(DateTime dt) =>
          dt.toIso8601String().split('.').first + 'Z';

      final response = await _dioClient.dio.post(
        '/protonest/streamTopic',
        data: {
          'deviceId': deviceId,
          'topic': topic,
          'startTime': formatIso(startTime),
          'endTime': formatIso(endTime),
          'pagination': '0',
          'pageSize': limit.toString(),
        },
      );

      if (response.statusCode == 200) {
        final data = response.data['data'];
        if (data is List) {
          return data;
        }
      }
      return [];
    } catch (e) {
      _logger.error('Error getting stream history: $e');
      return [];
    }
  }

  // ---------------------------------------------------------------------------
  // Parsing Helpers
  // ---------------------------------------------------------------------------

  /// Helper to parse the weird list-of-maps structure from Protonest
  DeviceState _parseDeviceStateList(List<dynamic> list) {
    // Map of topic name -> raw data map
    final Map<String, dynamic> topicMap = {};

    for (var item in list) {
      if (item is Map<String, dynamic>) {
        item.forEach((key, value) {
          topicMap[key] = value;
        });
      }
    }

    return DeviceState(
      fwVersion: _parseField(topicMap, 'fw_version'),
      wifiRssi: _parseField(topicMap, 'wifi_rssi'),
      volume: _parseField(topicMap, 'volume'),
      reboot: _parseField(topicMap, 'reboot'),
      findDevice: _parseField(topicMap, 'find_device'),
      responseStyle: _parseField(topicMap, 'response_style'),
      camFramesize: _parseField(topicMap, 'cam_framesize'),
      camQuality: _parseField(topicMap, 'cam_quality'),
      lastReply: _parseField(topicMap, 'last_reply', isVisionReply: true),
      updates: _parseField(topicMap, 'updates'),
    );
  }

  DeviceStateField? _parseField(
    Map<String, dynamic> source,
    String key, {
    bool isVisionReply = false,
  }) {
    final data = source[key];
    if (data == null) return null;
    return _parseTopicData(data, isVisionReply: isVisionReply);
  }

  DeviceStateField? _parseTopicData(
    dynamic data, {
    bool isVisionReply = false,
  }) {
    if (data is! Map<String, dynamic>) return null;

    try {
      final outerPayload = data['payload'];
      final timestampStr = data['timestamp'] as String?;
      final timestamp =
          timestampStr != null ? DateTime.parse(timestampStr) : DateTime.now();

      if (outerPayload is Map<String, dynamic>) {
        dynamic actualData = outerPayload;
        if (outerPayload.containsKey('payload')) {
           actualData = outerPayload['payload'];
        }

        // Handle VisionReply explicitly
        if (isVisionReply) {
             return DeviceStateField(
               value: VisionReply.fromJson(actualData as Map<String, dynamic>),
               lastUpdated: timestamp,
             );
        }

        // Handle primitive wrappers like { "value": 5 }
        if (actualData is Map<String, dynamic> &&
            actualData.containsKey('value') &&
            actualData.length == 1) {
             return DeviceStateField(
                value: actualData['value'],
                lastUpdated: timestamp,
             );
        }

        // Otherwise treat as the object itself or direct value
        return DeviceStateField(
          value: actualData,
          lastUpdated: timestamp,
        );
      }
      return null;
    } catch (e) {
      debugPrint('Error parsing topic data: $e');
      return null;
    }
  }
}
