import 'package:freezed_annotation/freezed_annotation.dart';

part 'device_state.freezed.dart';
part 'device_state.g.dart';

@freezed
class DeviceState with _$DeviceState {
  const factory DeviceState({
    DeviceStateField? fwVersion,
    DeviceStateField? wifiRssi,
    DeviceStateField? volume,
    DeviceStateField? reboot,
    DeviceStateField? findDevice,
    DeviceStateField? responseStyle,
    DeviceStateField? camFramesize,
    DeviceStateField? camQuality,
    DeviceStateField? lastReply, // Value is VisionReply object
    DeviceStateField? updates,
    @Default({}) Map<String, dynamic> unknownTopics,
  }) = _DeviceState;

  factory DeviceState.fromJson(Map<String, dynamic> json) =>
      _$DeviceStateFromJson(json);
}

@freezed
class DeviceStateField with _$DeviceStateField {
  const factory DeviceStateField({
    required dynamic value,
    required DateTime lastUpdated,
  }) = _DeviceStateField;

  factory DeviceStateField.fromJson(Map<String, dynamic> json) =>
      _$DeviceStateFieldFromJson(json);
}

@freezed
class VisionReply with _$VisionReply {
  const factory VisionReply({
    String? mode,
    String? text,
    @JsonKey(name: 'ts') int? timestamp,
    @JsonKey(name: 'latency_ms') int? latencyMs,
  }) = _VisionReply;

  factory VisionReply.fromJson(Map<String, dynamic> json) =>
      _$VisionReplyFromJson(json);
}
