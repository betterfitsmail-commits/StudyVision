// lib/providers/device_providers.dart

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/device.dart';
import '../repositories/device_repository.dart';
import 'auth_providers.dart';
import '../core/constants.dart';

final deviceRepositoryProvider = Provider<DeviceRepository?>((ref) {
  final user = ref.watch(currentUserProvider);
  if (user == null) return null;
  return DeviceRepository(uid: user.uid);
});

final devicesStreamProvider = StreamProvider<List<Device>>((ref) {
  final repo = ref.watch(deviceRepositoryProvider);
  if (repo == null) return const Stream.empty();
  return repo.watchDevices();
});

final selectedDeviceIdProvider =
    StateNotifierProvider<SelectedDeviceNotifier, String?>((ref) {
  return SelectedDeviceNotifier();
});

class SelectedDeviceNotifier extends StateNotifier<String?> {
  static const _key = 'selected_device_id';

  SelectedDeviceNotifier() : super(null) {
    _load();
  }

  Future<void> _load() async {
    final prefs = await SharedPreferences.getInstance();
    state = prefs.getString(_key) ?? AppConstants.defaultDeviceId;
  }

  Future<void> select(String deviceId) async {
    state = deviceId;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_key, deviceId);
  }
}
