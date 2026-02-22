// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'device_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

DeviceState _$DeviceStateFromJson(Map<String, dynamic> json) {
  return _DeviceState.fromJson(json);
}

/// @nodoc
mixin _$DeviceState {
  DeviceStateField? get fwVersion => throw _privateConstructorUsedError;
  DeviceStateField? get wifiRssi => throw _privateConstructorUsedError;
  DeviceStateField? get volume => throw _privateConstructorUsedError;
  DeviceStateField? get reboot => throw _privateConstructorUsedError;
  DeviceStateField? get findDevice => throw _privateConstructorUsedError;
  DeviceStateField? get responseStyle => throw _privateConstructorUsedError;
  DeviceStateField? get camFramesize => throw _privateConstructorUsedError;
  DeviceStateField? get camQuality => throw _privateConstructorUsedError;
  DeviceStateField? get lastReply =>
      throw _privateConstructorUsedError; // Value is VisionReply object
  DeviceStateField? get updates => throw _privateConstructorUsedError;
  Map<String, dynamic> get unknownTopics => throw _privateConstructorUsedError;

  /// Serializes this DeviceState to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of DeviceState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $DeviceStateCopyWith<DeviceState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DeviceStateCopyWith<$Res> {
  factory $DeviceStateCopyWith(
    DeviceState value,
    $Res Function(DeviceState) then,
  ) = _$DeviceStateCopyWithImpl<$Res, DeviceState>;
  @useResult
  $Res call({
    DeviceStateField? fwVersion,
    DeviceStateField? wifiRssi,
    DeviceStateField? volume,
    DeviceStateField? reboot,
    DeviceStateField? findDevice,
    DeviceStateField? responseStyle,
    DeviceStateField? camFramesize,
    DeviceStateField? camQuality,
    DeviceStateField? lastReply,
    DeviceStateField? updates,
    Map<String, dynamic> unknownTopics,
  });

  $DeviceStateFieldCopyWith<$Res>? get fwVersion;
  $DeviceStateFieldCopyWith<$Res>? get wifiRssi;
  $DeviceStateFieldCopyWith<$Res>? get volume;
  $DeviceStateFieldCopyWith<$Res>? get reboot;
  $DeviceStateFieldCopyWith<$Res>? get findDevice;
  $DeviceStateFieldCopyWith<$Res>? get responseStyle;
  $DeviceStateFieldCopyWith<$Res>? get camFramesize;
  $DeviceStateFieldCopyWith<$Res>? get camQuality;
  $DeviceStateFieldCopyWith<$Res>? get lastReply;
  $DeviceStateFieldCopyWith<$Res>? get updates;
}

/// @nodoc
class _$DeviceStateCopyWithImpl<$Res, $Val extends DeviceState>
    implements $DeviceStateCopyWith<$Res> {
  _$DeviceStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of DeviceState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? fwVersion = freezed,
    Object? wifiRssi = freezed,
    Object? volume = freezed,
    Object? reboot = freezed,
    Object? findDevice = freezed,
    Object? responseStyle = freezed,
    Object? camFramesize = freezed,
    Object? camQuality = freezed,
    Object? lastReply = freezed,
    Object? updates = freezed,
    Object? unknownTopics = null,
  }) {
    return _then(
      _value.copyWith(
            fwVersion: freezed == fwVersion
                ? _value.fwVersion
                : fwVersion // ignore: cast_nullable_to_non_nullable
                      as DeviceStateField?,
            wifiRssi: freezed == wifiRssi
                ? _value.wifiRssi
                : wifiRssi // ignore: cast_nullable_to_non_nullable
                      as DeviceStateField?,
            volume: freezed == volume
                ? _value.volume
                : volume // ignore: cast_nullable_to_non_nullable
                      as DeviceStateField?,
            reboot: freezed == reboot
                ? _value.reboot
                : reboot // ignore: cast_nullable_to_non_nullable
                      as DeviceStateField?,
            findDevice: freezed == findDevice
                ? _value.findDevice
                : findDevice // ignore: cast_nullable_to_non_nullable
                      as DeviceStateField?,
            responseStyle: freezed == responseStyle
                ? _value.responseStyle
                : responseStyle // ignore: cast_nullable_to_non_nullable
                      as DeviceStateField?,
            camFramesize: freezed == camFramesize
                ? _value.camFramesize
                : camFramesize // ignore: cast_nullable_to_non_nullable
                      as DeviceStateField?,
            camQuality: freezed == camQuality
                ? _value.camQuality
                : camQuality // ignore: cast_nullable_to_non_nullable
                      as DeviceStateField?,
            lastReply: freezed == lastReply
                ? _value.lastReply
                : lastReply // ignore: cast_nullable_to_non_nullable
                      as DeviceStateField?,
            updates: freezed == updates
                ? _value.updates
                : updates // ignore: cast_nullable_to_non_nullable
                      as DeviceStateField?,
            unknownTopics: null == unknownTopics
                ? _value.unknownTopics
                : unknownTopics // ignore: cast_nullable_to_non_nullable
                      as Map<String, dynamic>,
          )
          as $Val,
    );
  }

  /// Create a copy of DeviceState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $DeviceStateFieldCopyWith<$Res>? get fwVersion {
    if (_value.fwVersion == null) {
      return null;
    }

    return $DeviceStateFieldCopyWith<$Res>(_value.fwVersion!, (value) {
      return _then(_value.copyWith(fwVersion: value) as $Val);
    });
  }

  /// Create a copy of DeviceState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $DeviceStateFieldCopyWith<$Res>? get wifiRssi {
    if (_value.wifiRssi == null) {
      return null;
    }

    return $DeviceStateFieldCopyWith<$Res>(_value.wifiRssi!, (value) {
      return _then(_value.copyWith(wifiRssi: value) as $Val);
    });
  }

  /// Create a copy of DeviceState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $DeviceStateFieldCopyWith<$Res>? get volume {
    if (_value.volume == null) {
      return null;
    }

    return $DeviceStateFieldCopyWith<$Res>(_value.volume!, (value) {
      return _then(_value.copyWith(volume: value) as $Val);
    });
  }

  /// Create a copy of DeviceState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $DeviceStateFieldCopyWith<$Res>? get reboot {
    if (_value.reboot == null) {
      return null;
    }

    return $DeviceStateFieldCopyWith<$Res>(_value.reboot!, (value) {
      return _then(_value.copyWith(reboot: value) as $Val);
    });
  }

  /// Create a copy of DeviceState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $DeviceStateFieldCopyWith<$Res>? get findDevice {
    if (_value.findDevice == null) {
      return null;
    }

    return $DeviceStateFieldCopyWith<$Res>(_value.findDevice!, (value) {
      return _then(_value.copyWith(findDevice: value) as $Val);
    });
  }

  /// Create a copy of DeviceState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $DeviceStateFieldCopyWith<$Res>? get responseStyle {
    if (_value.responseStyle == null) {
      return null;
    }

    return $DeviceStateFieldCopyWith<$Res>(_value.responseStyle!, (value) {
      return _then(_value.copyWith(responseStyle: value) as $Val);
    });
  }

  /// Create a copy of DeviceState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $DeviceStateFieldCopyWith<$Res>? get camFramesize {
    if (_value.camFramesize == null) {
      return null;
    }

    return $DeviceStateFieldCopyWith<$Res>(_value.camFramesize!, (value) {
      return _then(_value.copyWith(camFramesize: value) as $Val);
    });
  }

  /// Create a copy of DeviceState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $DeviceStateFieldCopyWith<$Res>? get camQuality {
    if (_value.camQuality == null) {
      return null;
    }

    return $DeviceStateFieldCopyWith<$Res>(_value.camQuality!, (value) {
      return _then(_value.copyWith(camQuality: value) as $Val);
    });
  }

  /// Create a copy of DeviceState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $DeviceStateFieldCopyWith<$Res>? get lastReply {
    if (_value.lastReply == null) {
      return null;
    }

    return $DeviceStateFieldCopyWith<$Res>(_value.lastReply!, (value) {
      return _then(_value.copyWith(lastReply: value) as $Val);
    });
  }

  /// Create a copy of DeviceState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $DeviceStateFieldCopyWith<$Res>? get updates {
    if (_value.updates == null) {
      return null;
    }

    return $DeviceStateFieldCopyWith<$Res>(_value.updates!, (value) {
      return _then(_value.copyWith(updates: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$DeviceStateImplCopyWith<$Res>
    implements $DeviceStateCopyWith<$Res> {
  factory _$$DeviceStateImplCopyWith(
    _$DeviceStateImpl value,
    $Res Function(_$DeviceStateImpl) then,
  ) = __$$DeviceStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    DeviceStateField? fwVersion,
    DeviceStateField? wifiRssi,
    DeviceStateField? volume,
    DeviceStateField? reboot,
    DeviceStateField? findDevice,
    DeviceStateField? responseStyle,
    DeviceStateField? camFramesize,
    DeviceStateField? camQuality,
    DeviceStateField? lastReply,
    DeviceStateField? updates,
    Map<String, dynamic> unknownTopics,
  });

  @override
  $DeviceStateFieldCopyWith<$Res>? get fwVersion;
  @override
  $DeviceStateFieldCopyWith<$Res>? get wifiRssi;
  @override
  $DeviceStateFieldCopyWith<$Res>? get volume;
  @override
  $DeviceStateFieldCopyWith<$Res>? get reboot;
  @override
  $DeviceStateFieldCopyWith<$Res>? get findDevice;
  @override
  $DeviceStateFieldCopyWith<$Res>? get responseStyle;
  @override
  $DeviceStateFieldCopyWith<$Res>? get camFramesize;
  @override
  $DeviceStateFieldCopyWith<$Res>? get camQuality;
  @override
  $DeviceStateFieldCopyWith<$Res>? get lastReply;
  @override
  $DeviceStateFieldCopyWith<$Res>? get updates;
}

/// @nodoc
class __$$DeviceStateImplCopyWithImpl<$Res>
    extends _$DeviceStateCopyWithImpl<$Res, _$DeviceStateImpl>
    implements _$$DeviceStateImplCopyWith<$Res> {
  __$$DeviceStateImplCopyWithImpl(
    _$DeviceStateImpl _value,
    $Res Function(_$DeviceStateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of DeviceState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? fwVersion = freezed,
    Object? wifiRssi = freezed,
    Object? volume = freezed,
    Object? reboot = freezed,
    Object? findDevice = freezed,
    Object? responseStyle = freezed,
    Object? camFramesize = freezed,
    Object? camQuality = freezed,
    Object? lastReply = freezed,
    Object? updates = freezed,
    Object? unknownTopics = null,
  }) {
    return _then(
      _$DeviceStateImpl(
        fwVersion: freezed == fwVersion
            ? _value.fwVersion
            : fwVersion // ignore: cast_nullable_to_non_nullable
                  as DeviceStateField?,
        wifiRssi: freezed == wifiRssi
            ? _value.wifiRssi
            : wifiRssi // ignore: cast_nullable_to_non_nullable
                  as DeviceStateField?,
        volume: freezed == volume
            ? _value.volume
            : volume // ignore: cast_nullable_to_non_nullable
                  as DeviceStateField?,
        reboot: freezed == reboot
            ? _value.reboot
            : reboot // ignore: cast_nullable_to_non_nullable
                  as DeviceStateField?,
        findDevice: freezed == findDevice
            ? _value.findDevice
            : findDevice // ignore: cast_nullable_to_non_nullable
                  as DeviceStateField?,
        responseStyle: freezed == responseStyle
            ? _value.responseStyle
            : responseStyle // ignore: cast_nullable_to_non_nullable
                  as DeviceStateField?,
        camFramesize: freezed == camFramesize
            ? _value.camFramesize
            : camFramesize // ignore: cast_nullable_to_non_nullable
                  as DeviceStateField?,
        camQuality: freezed == camQuality
            ? _value.camQuality
            : camQuality // ignore: cast_nullable_to_non_nullable
                  as DeviceStateField?,
        lastReply: freezed == lastReply
            ? _value.lastReply
            : lastReply // ignore: cast_nullable_to_non_nullable
                  as DeviceStateField?,
        updates: freezed == updates
            ? _value.updates
            : updates // ignore: cast_nullable_to_non_nullable
                  as DeviceStateField?,
        unknownTopics: null == unknownTopics
            ? _value._unknownTopics
            : unknownTopics // ignore: cast_nullable_to_non_nullable
                  as Map<String, dynamic>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$DeviceStateImpl implements _DeviceState {
  const _$DeviceStateImpl({
    this.fwVersion,
    this.wifiRssi,
    this.volume,
    this.reboot,
    this.findDevice,
    this.responseStyle,
    this.camFramesize,
    this.camQuality,
    this.lastReply,
    this.updates,
    final Map<String, dynamic> unknownTopics = const {},
  }) : _unknownTopics = unknownTopics;

  factory _$DeviceStateImpl.fromJson(Map<String, dynamic> json) =>
      _$$DeviceStateImplFromJson(json);

  @override
  final DeviceStateField? fwVersion;
  @override
  final DeviceStateField? wifiRssi;
  @override
  final DeviceStateField? volume;
  @override
  final DeviceStateField? reboot;
  @override
  final DeviceStateField? findDevice;
  @override
  final DeviceStateField? responseStyle;
  @override
  final DeviceStateField? camFramesize;
  @override
  final DeviceStateField? camQuality;
  @override
  final DeviceStateField? lastReply;
  // Value is VisionReply object
  @override
  final DeviceStateField? updates;
  final Map<String, dynamic> _unknownTopics;
  @override
  @JsonKey()
  Map<String, dynamic> get unknownTopics {
    if (_unknownTopics is EqualUnmodifiableMapView) return _unknownTopics;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_unknownTopics);
  }

  @override
  String toString() {
    return 'DeviceState(fwVersion: $fwVersion, wifiRssi: $wifiRssi, volume: $volume, reboot: $reboot, findDevice: $findDevice, responseStyle: $responseStyle, camFramesize: $camFramesize, camQuality: $camQuality, lastReply: $lastReply, updates: $updates, unknownTopics: $unknownTopics)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DeviceStateImpl &&
            (identical(other.fwVersion, fwVersion) ||
                other.fwVersion == fwVersion) &&
            (identical(other.wifiRssi, wifiRssi) ||
                other.wifiRssi == wifiRssi) &&
            (identical(other.volume, volume) || other.volume == volume) &&
            (identical(other.reboot, reboot) || other.reboot == reboot) &&
            (identical(other.findDevice, findDevice) ||
                other.findDevice == findDevice) &&
            (identical(other.responseStyle, responseStyle) ||
                other.responseStyle == responseStyle) &&
            (identical(other.camFramesize, camFramesize) ||
                other.camFramesize == camFramesize) &&
            (identical(other.camQuality, camQuality) ||
                other.camQuality == camQuality) &&
            (identical(other.lastReply, lastReply) ||
                other.lastReply == lastReply) &&
            (identical(other.updates, updates) || other.updates == updates) &&
            const DeepCollectionEquality().equals(
              other._unknownTopics,
              _unknownTopics,
            ));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    fwVersion,
    wifiRssi,
    volume,
    reboot,
    findDevice,
    responseStyle,
    camFramesize,
    camQuality,
    lastReply,
    updates,
    const DeepCollectionEquality().hash(_unknownTopics),
  );

  /// Create a copy of DeviceState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$DeviceStateImplCopyWith<_$DeviceStateImpl> get copyWith =>
      __$$DeviceStateImplCopyWithImpl<_$DeviceStateImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$DeviceStateImplToJson(this);
  }
}

abstract class _DeviceState implements DeviceState {
  const factory _DeviceState({
    final DeviceStateField? fwVersion,
    final DeviceStateField? wifiRssi,
    final DeviceStateField? volume,
    final DeviceStateField? reboot,
    final DeviceStateField? findDevice,
    final DeviceStateField? responseStyle,
    final DeviceStateField? camFramesize,
    final DeviceStateField? camQuality,
    final DeviceStateField? lastReply,
    final DeviceStateField? updates,
    final Map<String, dynamic> unknownTopics,
  }) = _$DeviceStateImpl;

  factory _DeviceState.fromJson(Map<String, dynamic> json) =
      _$DeviceStateImpl.fromJson;

  @override
  DeviceStateField? get fwVersion;
  @override
  DeviceStateField? get wifiRssi;
  @override
  DeviceStateField? get volume;
  @override
  DeviceStateField? get reboot;
  @override
  DeviceStateField? get findDevice;
  @override
  DeviceStateField? get responseStyle;
  @override
  DeviceStateField? get camFramesize;
  @override
  DeviceStateField? get camQuality;
  @override
  DeviceStateField? get lastReply; // Value is VisionReply object
  @override
  DeviceStateField? get updates;
  @override
  Map<String, dynamic> get unknownTopics;

  /// Create a copy of DeviceState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$DeviceStateImplCopyWith<_$DeviceStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

DeviceStateField _$DeviceStateFieldFromJson(Map<String, dynamic> json) {
  return _DeviceStateField.fromJson(json);
}

/// @nodoc
mixin _$DeviceStateField {
  dynamic get value => throw _privateConstructorUsedError;
  DateTime get lastUpdated => throw _privateConstructorUsedError;

  /// Serializes this DeviceStateField to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of DeviceStateField
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $DeviceStateFieldCopyWith<DeviceStateField> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DeviceStateFieldCopyWith<$Res> {
  factory $DeviceStateFieldCopyWith(
    DeviceStateField value,
    $Res Function(DeviceStateField) then,
  ) = _$DeviceStateFieldCopyWithImpl<$Res, DeviceStateField>;
  @useResult
  $Res call({dynamic value, DateTime lastUpdated});
}

/// @nodoc
class _$DeviceStateFieldCopyWithImpl<$Res, $Val extends DeviceStateField>
    implements $DeviceStateFieldCopyWith<$Res> {
  _$DeviceStateFieldCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of DeviceStateField
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? value = freezed, Object? lastUpdated = null}) {
    return _then(
      _value.copyWith(
            value: freezed == value
                ? _value.value
                : value // ignore: cast_nullable_to_non_nullable
                      as dynamic,
            lastUpdated: null == lastUpdated
                ? _value.lastUpdated
                : lastUpdated // ignore: cast_nullable_to_non_nullable
                      as DateTime,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$DeviceStateFieldImplCopyWith<$Res>
    implements $DeviceStateFieldCopyWith<$Res> {
  factory _$$DeviceStateFieldImplCopyWith(
    _$DeviceStateFieldImpl value,
    $Res Function(_$DeviceStateFieldImpl) then,
  ) = __$$DeviceStateFieldImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({dynamic value, DateTime lastUpdated});
}

/// @nodoc
class __$$DeviceStateFieldImplCopyWithImpl<$Res>
    extends _$DeviceStateFieldCopyWithImpl<$Res, _$DeviceStateFieldImpl>
    implements _$$DeviceStateFieldImplCopyWith<$Res> {
  __$$DeviceStateFieldImplCopyWithImpl(
    _$DeviceStateFieldImpl _value,
    $Res Function(_$DeviceStateFieldImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of DeviceStateField
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? value = freezed, Object? lastUpdated = null}) {
    return _then(
      _$DeviceStateFieldImpl(
        value: freezed == value
            ? _value.value
            : value // ignore: cast_nullable_to_non_nullable
                  as dynamic,
        lastUpdated: null == lastUpdated
            ? _value.lastUpdated
            : lastUpdated // ignore: cast_nullable_to_non_nullable
                  as DateTime,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$DeviceStateFieldImpl implements _DeviceStateField {
  const _$DeviceStateFieldImpl({
    required this.value,
    required this.lastUpdated,
  });

  factory _$DeviceStateFieldImpl.fromJson(Map<String, dynamic> json) =>
      _$$DeviceStateFieldImplFromJson(json);

  @override
  final dynamic value;
  @override
  final DateTime lastUpdated;

  @override
  String toString() {
    return 'DeviceStateField(value: $value, lastUpdated: $lastUpdated)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DeviceStateFieldImpl &&
            const DeepCollectionEquality().equals(other.value, value) &&
            (identical(other.lastUpdated, lastUpdated) ||
                other.lastUpdated == lastUpdated));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    const DeepCollectionEquality().hash(value),
    lastUpdated,
  );

  /// Create a copy of DeviceStateField
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$DeviceStateFieldImplCopyWith<_$DeviceStateFieldImpl> get copyWith =>
      __$$DeviceStateFieldImplCopyWithImpl<_$DeviceStateFieldImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$DeviceStateFieldImplToJson(this);
  }
}

abstract class _DeviceStateField implements DeviceStateField {
  const factory _DeviceStateField({
    required final dynamic value,
    required final DateTime lastUpdated,
  }) = _$DeviceStateFieldImpl;

  factory _DeviceStateField.fromJson(Map<String, dynamic> json) =
      _$DeviceStateFieldImpl.fromJson;

  @override
  dynamic get value;
  @override
  DateTime get lastUpdated;

  /// Create a copy of DeviceStateField
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$DeviceStateFieldImplCopyWith<_$DeviceStateFieldImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

VisionReply _$VisionReplyFromJson(Map<String, dynamic> json) {
  return _VisionReply.fromJson(json);
}

/// @nodoc
mixin _$VisionReply {
  String? get mode => throw _privateConstructorUsedError;
  String? get text => throw _privateConstructorUsedError;
  @JsonKey(name: 'ts')
  int? get timestamp => throw _privateConstructorUsedError;
  @JsonKey(name: 'latency_ms')
  int? get latencyMs => throw _privateConstructorUsedError;

  /// Serializes this VisionReply to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of VisionReply
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $VisionReplyCopyWith<VisionReply> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $VisionReplyCopyWith<$Res> {
  factory $VisionReplyCopyWith(
    VisionReply value,
    $Res Function(VisionReply) then,
  ) = _$VisionReplyCopyWithImpl<$Res, VisionReply>;
  @useResult
  $Res call({
    String? mode,
    String? text,
    @JsonKey(name: 'ts') int? timestamp,
    @JsonKey(name: 'latency_ms') int? latencyMs,
  });
}

/// @nodoc
class _$VisionReplyCopyWithImpl<$Res, $Val extends VisionReply>
    implements $VisionReplyCopyWith<$Res> {
  _$VisionReplyCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of VisionReply
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? mode = freezed,
    Object? text = freezed,
    Object? timestamp = freezed,
    Object? latencyMs = freezed,
  }) {
    return _then(
      _value.copyWith(
            mode: freezed == mode
                ? _value.mode
                : mode // ignore: cast_nullable_to_non_nullable
                      as String?,
            text: freezed == text
                ? _value.text
                : text // ignore: cast_nullable_to_non_nullable
                      as String?,
            timestamp: freezed == timestamp
                ? _value.timestamp
                : timestamp // ignore: cast_nullable_to_non_nullable
                      as int?,
            latencyMs: freezed == latencyMs
                ? _value.latencyMs
                : latencyMs // ignore: cast_nullable_to_non_nullable
                      as int?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$VisionReplyImplCopyWith<$Res>
    implements $VisionReplyCopyWith<$Res> {
  factory _$$VisionReplyImplCopyWith(
    _$VisionReplyImpl value,
    $Res Function(_$VisionReplyImpl) then,
  ) = __$$VisionReplyImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String? mode,
    String? text,
    @JsonKey(name: 'ts') int? timestamp,
    @JsonKey(name: 'latency_ms') int? latencyMs,
  });
}

/// @nodoc
class __$$VisionReplyImplCopyWithImpl<$Res>
    extends _$VisionReplyCopyWithImpl<$Res, _$VisionReplyImpl>
    implements _$$VisionReplyImplCopyWith<$Res> {
  __$$VisionReplyImplCopyWithImpl(
    _$VisionReplyImpl _value,
    $Res Function(_$VisionReplyImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of VisionReply
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? mode = freezed,
    Object? text = freezed,
    Object? timestamp = freezed,
    Object? latencyMs = freezed,
  }) {
    return _then(
      _$VisionReplyImpl(
        mode: freezed == mode
            ? _value.mode
            : mode // ignore: cast_nullable_to_non_nullable
                  as String?,
        text: freezed == text
            ? _value.text
            : text // ignore: cast_nullable_to_non_nullable
                  as String?,
        timestamp: freezed == timestamp
            ? _value.timestamp
            : timestamp // ignore: cast_nullable_to_non_nullable
                  as int?,
        latencyMs: freezed == latencyMs
            ? _value.latencyMs
            : latencyMs // ignore: cast_nullable_to_non_nullable
                  as int?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$VisionReplyImpl implements _VisionReply {
  const _$VisionReplyImpl({
    this.mode,
    this.text,
    @JsonKey(name: 'ts') this.timestamp,
    @JsonKey(name: 'latency_ms') this.latencyMs,
  });

  factory _$VisionReplyImpl.fromJson(Map<String, dynamic> json) =>
      _$$VisionReplyImplFromJson(json);

  @override
  final String? mode;
  @override
  final String? text;
  @override
  @JsonKey(name: 'ts')
  final int? timestamp;
  @override
  @JsonKey(name: 'latency_ms')
  final int? latencyMs;

  @override
  String toString() {
    return 'VisionReply(mode: $mode, text: $text, timestamp: $timestamp, latencyMs: $latencyMs)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$VisionReplyImpl &&
            (identical(other.mode, mode) || other.mode == mode) &&
            (identical(other.text, text) || other.text == text) &&
            (identical(other.timestamp, timestamp) ||
                other.timestamp == timestamp) &&
            (identical(other.latencyMs, latencyMs) ||
                other.latencyMs == latencyMs));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, mode, text, timestamp, latencyMs);

  /// Create a copy of VisionReply
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$VisionReplyImplCopyWith<_$VisionReplyImpl> get copyWith =>
      __$$VisionReplyImplCopyWithImpl<_$VisionReplyImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$VisionReplyImplToJson(this);
  }
}

abstract class _VisionReply implements VisionReply {
  const factory _VisionReply({
    final String? mode,
    final String? text,
    @JsonKey(name: 'ts') final int? timestamp,
    @JsonKey(name: 'latency_ms') final int? latencyMs,
  }) = _$VisionReplyImpl;

  factory _VisionReply.fromJson(Map<String, dynamic> json) =
      _$VisionReplyImpl.fromJson;

  @override
  String? get mode;
  @override
  String? get text;
  @override
  @JsonKey(name: 'ts')
  int? get timestamp;
  @override
  @JsonKey(name: 'latency_ms')
  int? get latencyMs;

  /// Create a copy of VisionReply
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$VisionReplyImplCopyWith<_$VisionReplyImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
