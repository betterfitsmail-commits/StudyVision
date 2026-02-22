// lib/models/device.dart

import 'package:cloud_firestore/cloud_firestore.dart';

class Device {
  final String deviceId;
  final String nickname;
  final DateTime createdAt;

  const Device({
    required this.deviceId,
    required this.nickname,
    required this.createdAt,
  });

  factory Device.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return Device(
      deviceId: doc.id,
      nickname: data['nickname'] as String? ?? doc.id,
      createdAt: (data['createdAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
    );
  }

  Map<String, dynamic> toFirestore() => {
        'nickname': nickname,
        'createdAt': FieldValue.serverTimestamp(),
      };
}
