// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'heritage_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

HeritageModel _$HeritageModelFromJson(Map<String, dynamic> json) {
  return _HeritageModel.fromJson(json);
}

/// @nodoc
mixin _$HeritageModel {
  String get heritageId => throw _privateConstructorUsedError;
  String get title => throw _privateConstructorUsedError;
  String get content => throw _privateConstructorUsedError;
  List<String> get mediaUrls => throw _privateConstructorUsedError;
  String get authorId => throw _privateConstructorUsedError; // User UID
  @TimestampConverter()
  DateTime get createdAt => throw _privateConstructorUsedError;
  @TimestampConverter()
  DateTime? get updatedAt => throw _privateConstructorUsedError;

  /// Serializes this HeritageModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of HeritageModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $HeritageModelCopyWith<HeritageModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $HeritageModelCopyWith<$Res> {
  factory $HeritageModelCopyWith(
          HeritageModel value, $Res Function(HeritageModel) then) =
      _$HeritageModelCopyWithImpl<$Res, HeritageModel>;
  @useResult
  $Res call(
      {String heritageId,
      String title,
      String content,
      List<String> mediaUrls,
      String authorId,
      @TimestampConverter() DateTime createdAt,
      @TimestampConverter() DateTime? updatedAt});
}

/// @nodoc
class _$HeritageModelCopyWithImpl<$Res, $Val extends HeritageModel>
    implements $HeritageModelCopyWith<$Res> {
  _$HeritageModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of HeritageModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? heritageId = null,
    Object? title = null,
    Object? content = null,
    Object? mediaUrls = null,
    Object? authorId = null,
    Object? createdAt = null,
    Object? updatedAt = freezed,
  }) {
    return _then(_value.copyWith(
      heritageId: null == heritageId
          ? _value.heritageId
          : heritageId // ignore: cast_nullable_to_non_nullable
              as String,
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      content: null == content
          ? _value.content
          : content // ignore: cast_nullable_to_non_nullable
              as String,
      mediaUrls: null == mediaUrls
          ? _value.mediaUrls
          : mediaUrls // ignore: cast_nullable_to_non_nullable
              as List<String>,
      authorId: null == authorId
          ? _value.authorId
          : authorId // ignore: cast_nullable_to_non_nullable
              as String,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$HeritageModelImplCopyWith<$Res>
    implements $HeritageModelCopyWith<$Res> {
  factory _$$HeritageModelImplCopyWith(
          _$HeritageModelImpl value, $Res Function(_$HeritageModelImpl) then) =
      __$$HeritageModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String heritageId,
      String title,
      String content,
      List<String> mediaUrls,
      String authorId,
      @TimestampConverter() DateTime createdAt,
      @TimestampConverter() DateTime? updatedAt});
}

/// @nodoc
class __$$HeritageModelImplCopyWithImpl<$Res>
    extends _$HeritageModelCopyWithImpl<$Res, _$HeritageModelImpl>
    implements _$$HeritageModelImplCopyWith<$Res> {
  __$$HeritageModelImplCopyWithImpl(
      _$HeritageModelImpl _value, $Res Function(_$HeritageModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of HeritageModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? heritageId = null,
    Object? title = null,
    Object? content = null,
    Object? mediaUrls = null,
    Object? authorId = null,
    Object? createdAt = null,
    Object? updatedAt = freezed,
  }) {
    return _then(_$HeritageModelImpl(
      heritageId: null == heritageId
          ? _value.heritageId
          : heritageId // ignore: cast_nullable_to_non_nullable
              as String,
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      content: null == content
          ? _value.content
          : content // ignore: cast_nullable_to_non_nullable
              as String,
      mediaUrls: null == mediaUrls
          ? _value._mediaUrls
          : mediaUrls // ignore: cast_nullable_to_non_nullable
              as List<String>,
      authorId: null == authorId
          ? _value.authorId
          : authorId // ignore: cast_nullable_to_non_nullable
              as String,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$HeritageModelImpl implements _HeritageModel {
  const _$HeritageModelImpl(
      {required this.heritageId,
      required this.title,
      required this.content,
      final List<String> mediaUrls = const [],
      required this.authorId,
      @TimestampConverter() required this.createdAt,
      @TimestampConverter() this.updatedAt})
      : _mediaUrls = mediaUrls;

  factory _$HeritageModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$HeritageModelImplFromJson(json);

  @override
  final String heritageId;
  @override
  final String title;
  @override
  final String content;
  final List<String> _mediaUrls;
  @override
  @JsonKey()
  List<String> get mediaUrls {
    if (_mediaUrls is EqualUnmodifiableListView) return _mediaUrls;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_mediaUrls);
  }

  @override
  final String authorId;
// User UID
  @override
  @TimestampConverter()
  final DateTime createdAt;
  @override
  @TimestampConverter()
  final DateTime? updatedAt;

  @override
  String toString() {
    return 'HeritageModel(heritageId: $heritageId, title: $title, content: $content, mediaUrls: $mediaUrls, authorId: $authorId, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$HeritageModelImpl &&
            (identical(other.heritageId, heritageId) ||
                other.heritageId == heritageId) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.content, content) || other.content == content) &&
            const DeepCollectionEquality()
                .equals(other._mediaUrls, _mediaUrls) &&
            (identical(other.authorId, authorId) ||
                other.authorId == authorId) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      heritageId,
      title,
      content,
      const DeepCollectionEquality().hash(_mediaUrls),
      authorId,
      createdAt,
      updatedAt);

  /// Create a copy of HeritageModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$HeritageModelImplCopyWith<_$HeritageModelImpl> get copyWith =>
      __$$HeritageModelImplCopyWithImpl<_$HeritageModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$HeritageModelImplToJson(
      this,
    );
  }
}

abstract class _HeritageModel implements HeritageModel {
  const factory _HeritageModel(
      {required final String heritageId,
      required final String title,
      required final String content,
      final List<String> mediaUrls,
      required final String authorId,
      @TimestampConverter() required final DateTime createdAt,
      @TimestampConverter() final DateTime? updatedAt}) = _$HeritageModelImpl;

  factory _HeritageModel.fromJson(Map<String, dynamic> json) =
      _$HeritageModelImpl.fromJson;

  @override
  String get heritageId;
  @override
  String get title;
  @override
  String get content;
  @override
  List<String> get mediaUrls;
  @override
  String get authorId; // User UID
  @override
  @TimestampConverter()
  DateTime get createdAt;
  @override
  @TimestampConverter()
  DateTime? get updatedAt;

  /// Create a copy of HeritageModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$HeritageModelImplCopyWith<_$HeritageModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
