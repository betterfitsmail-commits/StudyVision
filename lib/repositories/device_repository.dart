// lib/repositories/device_repository.dart

import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/device.dart';
import '../core/app_logger.dart';

class DeviceRepository {
  final FirebaseFirestore _firestore;
  final String uid;
  final _log = AppLogger.instance;

  DeviceRepository({required this.uid, FirebaseFirestore? firestore})
      : _firestore = firestore ?? FirebaseFirestore.instance;

  CollectionReference get _devicesCol =>
      _firestore.collection('users').doc(uid).collection('devices');

  Stream<List<Device>> watchDevices() {
    return _devicesCol
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snap) => snap.docs.map(Device.fromFirestore).toList());
  }

  Future<List<Device>> getDevices() async {
    final snap =
        await _devicesCol.orderBy('createdAt', descending: true).get();
    return snap.docs.map(Device.fromFirestore).toList();
  }

  Future<void> addDevice({
    required String deviceId,
    required String nickname,
  }) async {
    _log.info('Adding device: $deviceId ($nickname)');
    await _devicesCol.doc(deviceId).set({
      'nickname': nickname,
      'createdAt': FieldValue.serverTimestamp(),
    });
  }

  Future<void> removeDevice(String deviceId) async {
    _log.info('Removing device: $deviceId');
    await _devicesCol.doc(deviceId).delete();
  }

  Future<void> updateNickname(String deviceId, String nickname) async {
    _log.info('Renaming device $deviceId → $nickname');
    await _devicesCol.doc(deviceId).update({'nickname': nickname});
  }

  Future<bool> deviceExists(String deviceId) async {
    final doc = await _devicesCol.doc(deviceId).get();
    return doc.exists;
  }
}
