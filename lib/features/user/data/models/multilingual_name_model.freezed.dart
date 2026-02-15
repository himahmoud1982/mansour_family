// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'multilingual_name_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

MultilingualNameModel _$MultilingualNameModelFromJson(
    Map<String, dynamic> json) {
  return _MultilingualNameModel.fromJson(json);
}

/// @nodoc
mixin _$MultilingualNameModel {
  String get ar => throw _privateConstructorUsedError;
  String get en => throw _privateConstructorUsedError;

  /// Serializes this MultilingualNameModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of MultilingualNameModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $MultilingualNameModelCopyWith<MultilingualNameModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MultilingualNameModelCopyWith<$Res> {
  factory $MultilingualNameModelCopyWith(MultilingualNameModel value,
          $Res Function(MultilingualNameModel) then) =
      _$MultilingualNameModelCopyWithImpl<$Res, MultilingualNameModel>;
  @useResult
  $Res call({String ar, String en});
}

/// @nodoc
class _$MultilingualNameModelCopyWithImpl<$Res,
        $Val extends MultilingualNameModel>
    implements $MultilingualNameModelCopyWith<$Res> {
  _$MultilingualNameModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of MultilingualNameModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? ar = null,
    Object? en = null,
  }) {
    return _then(_value.copyWith(
      ar: null == ar
          ? _value.ar
          : ar // ignore: cast_nullable_to_non_nullable
              as String,
      en: null == en
          ? _value.en
          : en // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$MultilingualNameModelImplCopyWith<$Res>
    implements $MultilingualNameModelCopyWith<$Res> {
  factory _$$MultilingualNameModelImplCopyWith(
          _$MultilingualNameModelImpl value,
          $Res Function(_$MultilingualNameModelImpl) then) =
      __$$MultilingualNameModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String ar, String en});
}

/// @nodoc
class __$$MultilingualNameModelImplCopyWithImpl<$Res>
    extends _$MultilingualNameModelCopyWithImpl<$Res,
        _$MultilingualNameModelImpl>
    implements _$$MultilingualNameModelImplCopyWith<$Res> {
  __$$MultilingualNameModelImplCopyWithImpl(_$MultilingualNameModelImpl _value,
      $Res Function(_$MultilingualNameModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of MultilingualNameModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? ar = null,
    Object? en = null,
  }) {
    return _then(_$MultilingualNameModelImpl(
      ar: null == ar
          ? _value.ar
          : ar // ignore: cast_nullable_to_non_nullable
              as String,
      en: null == en
          ? _value.en
          : en // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$MultilingualNameModelImpl implements _MultilingualNameModel {
  const _$MultilingualNameModelImpl({required this.ar, required this.en});

  factory _$MultilingualNameModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$MultilingualNameModelImplFromJson(json);

  @override
  final String ar;
  @override
  final String en;

  @override
  String toString() {
    return 'MultilingualNameModel(ar: $ar, en: $en)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MultilingualNameModelImpl &&
            (identical(other.ar, ar) || other.ar == ar) &&
            (identical(other.en, en) || other.en == en));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, ar, en);

  /// Create a copy of MultilingualNameModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$MultilingualNameModelImplCopyWith<_$MultilingualNameModelImpl>
      get copyWith => __$$MultilingualNameModelImplCopyWithImpl<
          _$MultilingualNameModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$MultilingualNameModelImplToJson(
      this,
    );
  }
}

abstract class _MultilingualNameModel implements MultilingualNameModel {
  const factory _MultilingualNameModel(
      {required final String ar,
      required final String en}) = _$MultilingualNameModelImpl;

  factory _MultilingualNameModel.fromJson(Map<String, dynamic> json) =
      _$MultilingualNameModelImpl.fromJson;

  @override
  String get ar;
  @override
  String get en;

  /// Create a copy of MultilingualNameModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$MultilingualNameModelImplCopyWith<_$MultilingualNameModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}
