import 'dart:async';
import 'dart:convert';
import 'package:stomp_dart_client/stomp_dart_client.dart';
import '../core/app_logger.dart';
import '../core/constants.dart';
import '../models/device_state.dart';
import 'protonest_service.dart';

class WebSocketService {
  final ProtonestService _protonestService;
  final AppLogger _logger;

  StompClient? _client;
  String? _currentDeviceId;
  
  // Stream controllers to broadcast updates to the app
  final _stateController = StreamController<({String topic, DeviceStateField data})>.broadcast();
  final _streamController = StreamController<VisionReply>.broadcast();
  final _connectionStatusController = StreamController<bool>.broadcast();

  WebSocketService(this._protonestService, this._logger);

  // Expose streams
  Stream<({String topic, DeviceStateField data})> get stateUpdates => _stateController.stream;
  Stream<VisionReply> get streamUpdates => _streamController.stream;
  Stream<bool> get connectionStatus => _connectionStatusController.stream;

  Future<void> connect(String deviceId) async {
    if (_client != null && _client!.connected && _currentDeviceId == deviceId) {
      return; // Already connected to this device
    }

    // Disconnect if connected to another device or re-connecting
    disconnect();
    _currentDeviceId = deviceId;

    _logger.info('WS: Fetching token for WebSocket...');
    final token = await _protonestService.getWsToken();
    if (token == null) {
      _logger.error('WS: Failed to get WS token');
      _connectionStatusController.add(false);
      return;
    }

    final url = '${AppConstants.protonestWsUrl}?token=$token';
    _logger.info('WS: Connecting to $url');

    _client = StompClient(
      config: StompConfig(
        url: url,
        onConnect: (frame) => _onConnect(frame, deviceId),
        onWebSocketError: (error) {
          _logger.error('WS: Error $error');
          _connectionStatusController.add(false);
        },
        onDisconnect: (frame) {
          _logger.info('WS: Disconnected');
          _connectionStatusController.add(false);
        },
        onStompError: (frame) {
          _logger.error('WS: Stomp Error ${frame.body}');
        },
        // Auto reconnect
        reconnectDelay: const Duration(seconds: 5),
      ),
    );

    _client!.activate();
  }

  void disconnect() {
    if (_client != null) {
      _client!.deactivate();
      _client = null;
    }
    _currentDeviceId = null;
    _connectionStatusController.add(false);
  }

  void _onConnect(StompFrame frame, String deviceId) {
    _logger.info('WS: Connected! Subscribing to device $deviceId');
    _connectionStatusController.add(true);

    // Subscribe to State Updates
    _client!.subscribe(
      destination: '/topic/state/$deviceId',
      callback: (frame) {
        if (frame.body != null) {
          try {
            final json = jsonDecode(frame.body!);
             // Expected format: { "topic": "volume", "payload": { "value": 50, "timestamp": ... } }
             // Or maybe just the payload? Docs are vague on the wrapper.
             // Usually /topic/state broadcasts the FULL state wrapper.
             // Let's assume standard Protonest format: { topic, payload, deviceId }
             
             if (json is Map<String, dynamic>) {
               final topic = json['topic'] as String?;
               if (topic != null) {
                 // Use the existing parsing logic from ProtonestService if possible, 
                 // but here we just need to reconstruct a DeviceStateField.
                 // Let's manually parse for now to be safe.
                 final payload = json['payload'];
                 final timestampStr = json['timestamp'] as String?; // or inside payload?
                 final timestamp = timestampStr != null 
                     ? DateTime.tryParse(timestampStr) ?? DateTime.now() 
                     : DateTime.now();

                 // Extract value
                 dynamic value;
                 if (payload is Map && payload.containsKey('value')) {
                    value = payload['value'];
                 } else {
                    value = payload;
                 }
                 
                 final field = DeviceStateField(value: value, lastUpdated: timestamp);
                 _stateController.add((topic: topic, data: field));
               }
             }
          } catch (e) {
            _logger.error('WS: Error parsing state update: $e');
          }
        }
      },
    );

    // Subscribe to Stream Updates (Vision Replies)
    _client!.subscribe(
      destination: '/topic/stream/$deviceId',
      callback: (frame) {
        if (frame.body != null) {
          try {
            final json = jsonDecode(frame.body!) as Map<String, dynamic>;
            // Similar format: { topic, payload, ... } where payload is the VisionReply JSON
            // Or maybe payload IS the VisionReply?
            // Docs say: "Stream Updates: /topic/stream/<deviceId>"
            
            // Let's assume the body IS the record.
            // If it follows the pattern:
            if (json['payload'] != null) {
               // payload might be a string (JSON string) or map
               dynamic payload = json['payload'];
               if (payload is String) {
                 payload = jsonDecode(payload);
               }
               
               if (payload is Map<String, dynamic>) {
                 final reply = VisionReply.fromJson(payload);
                 _streamController.add(reply);
               }
            }
          } catch (e) {
            _logger.error('WS: Error parsing stream update: $e');
          }
        }
      },
    );
  }
}
