// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'device_state.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$DeviceStateImpl _$$DeviceStateImplFromJson(
  Map<String, dynamic> json,
) => _$DeviceStateImpl(
  fwVersion: json['fwVersion'] == null
      ? null
      : DeviceStateField.fromJson(json['fwVersion'] as Map<String, dynamic>),
  wifiRssi: json['wifiRssi'] == null
      ? null
      : DeviceStateField.fromJson(json['wifiRssi'] as Map<String, dynamic>),
  volume: json['volume'] == null
      ? null
      : DeviceStateField.fromJson(json['volume'] as Map<String, dynamic>),
  reboot: json['reboot'] == null
      ? null
      : DeviceStateField.fromJson(json['reboot'] as Map<String, dynamic>),
  findDevice: json['findDevice'] == null
      ? null
      : DeviceStateField.fromJson(json['findDevice'] as Map<String, dynamic>),
  responseStyle: json['responseStyle'] == null
      ? null
      : DeviceStateField.fromJson(
          json['responseStyle'] as Map<String, dynamic>,
        ),
  camFramesize: json['camFramesize'] == null
      ? null
      : DeviceStateField.fromJson(json['camFramesize'] as Map<String, dynamic>),
  camQuality: json['camQuality'] == null
      ? null
      : DeviceStateField.fromJson(json['camQuality'] as Map<String, dynamic>),
  lastReply: json['lastReply'] == null
      ? null
      : DeviceStateField.fromJson(json['lastReply'] as Map<String, dynamic>),
  updates: json['updates'] == null
      ? null
      : DeviceStateField.fromJson(json['updates'] as Map<String, dynamic>),
  unknownTopics: json['unknownTopics'] as Map<String, dynamic>? ?? const {},
);

Map<String, dynamic> _$$DeviceStateImplToJson(_$DeviceStateImpl instance) =>
    <String, dynamic>{
      'fwVersion': instance.fwVersion,
      'wifiRssi': instance.wifiRssi,
      'volume': instance.volume,
      'reboot': instance.reboot,
      'findDevice': instance.findDevice,
      'responseStyle': instance.responseStyle,
      'camFramesize': instance.camFramesize,
      'camQuality': instance.camQuality,
      'lastReply': instance.lastReply,
      'updates': instance.updates,
      'unknownTopics': instance.unknownTopics,
    };

_$DeviceStateFieldImpl _$$DeviceStateFieldImplFromJson(
  Map<String, dynamic> json,
) => _$DeviceStateFieldImpl(
  value: json['value'],
  lastUpdated: DateTime.parse(json['lastUpdated'] as String),
);

Map<String, dynamic> _$$DeviceStateFieldImplToJson(
  _$DeviceStateFieldImpl instance,
) => <String, dynamic>{
  'value': instance.value,
  'lastUpdated': instance.lastUpdated.toIso8601String(),
};

_$VisionReplyImpl _$$VisionReplyImplFromJson(Map<String, dynamic> json) =>
    _$VisionReplyImpl(
      mode: json['mode'] as String?,
      text: json['text'] as String?,
      timestamp: (json['ts'] as num?)?.toInt(),
      latencyMs: (json['latency_ms'] as num?)?.toInt(),
    );

Map<String, dynamic> _$$VisionReplyImplToJson(_$VisionReplyImpl instance) =>
    <String, dynamic>{
      'mode': instance.mode,
      'text': instance.text,
      'ts': instance.timestamp,
      'latency_ms': instance.latencyMs,
    };
