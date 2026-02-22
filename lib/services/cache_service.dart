// lib/services/cache_service.dart
//
// Hive-based offline cache for device state and vision replies.

import 'dart:convert';
import 'package:hive/hive.dart';
import '../models/device_state.dart';
import '../core/app_logger.dart';

class CacheService {
  CacheService._();
  static final CacheService instance = CacheService._();

  static const String _stateBoxName = 'device_state_cache';
  static const String _repliesBoxName = 'vision_replies_cache';
  static const int _maxReplies = 50;

  final _log = AppLogger.instance;

  Box? _stateBox;
  Box? _repliesBox;

  Future<void> init() async {
    _stateBox = await Hive.openBox(_stateBoxName);
    _repliesBox = await Hive.openBox(_repliesBoxName);
    _log.info('CacheService initialized');
  }

  // ── Device State ─────────────────────────────────────────────────────
  // ── Device State ─────────────────────────────────────────────────────
  Future<void> cacheDeviceState(
      String deviceId, DeviceState state) async {
    // DeviceState is freezed, so use toJson()
    await _stateBox?.put(deviceId, jsonEncode(state.toJson()));
  }

  DeviceState? getCachedDeviceState(String deviceId) {
    final raw = _stateBox?.get(deviceId) as String?;
    if (raw == null) return null;
    try {
      final json = jsonDecode(raw) as Map<String, dynamic>;
      return DeviceState.fromJson(json);
    } catch (e) {
      _log.warn('Cache parse error (state): $e');
      return null;
    }
  }

  // ── Vision Replies ───────────────────────────────────────────────────
  Future<void> cacheVisionReplies(
      String deviceId, List<VisionReply> replies) async {
    final limited = replies.take(_maxReplies).toList();
    final encoded = jsonEncode(limited.map((r) => r.toJson()).toList());
    await _repliesBox?.put(deviceId, encoded);
  }

  List<VisionReply> getCachedVisionReplies(String deviceId) {
    final raw = _repliesBox?.get(deviceId) as String?;
    if (raw == null) return [];
    try {
      final list = jsonDecode(raw) as List<dynamic>;
      return list
          .map((e) => VisionReply.fromJson(e as Map<String, dynamic>))
          .toList();
    } catch (e) {
      _log.warn('Cache parse error (replies): $e');
      return [];
    }
  }

  Future<void> clearAll() async {
    await _stateBox?.clear();
    await _repliesBox?.clear();
  }
}
