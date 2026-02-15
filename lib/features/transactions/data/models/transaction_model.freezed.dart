// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'transaction_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

TransactionModel _$TransactionModelFromJson(Map<String, dynamic> json) {
  return _TransactionModel.fromJson(json);
}

/// @nodoc
mixin _$TransactionModel {
  String get transactionId => throw _privateConstructorUsedError;
  TransactionType get type => throw _privateConstructorUsedError;
  double get amount => throw _privateConstructorUsedError;
  TransactionStatus get status => throw _privateConstructorUsedError;
  String? get proofImageUrl =>
      throw _privateConstructorUsedError; // Firebase Storage URL for receipt
  String? get rejectionReason => throw _privateConstructorUsedError;
  List<String> get relatedUsers =>
      throw _privateConstructorUsedError; // UIDs affected by this transaction
  String get performedBy =>
      throw _privateConstructorUsedError; // Admin UID or User UID who performed the action
  String? get description => throw _privateConstructorUsedError;
  String? get fundId =>
      throw _privateConstructorUsedError; // Related fund (if applicable)
  @TimestampConverter()
  DateTime get createdAt => throw _privateConstructorUsedError;
  @TimestampConverter()
  DateTime? get updatedAt => throw _privateConstructorUsedError;

  /// Serializes this TransactionModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of TransactionModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TransactionModelCopyWith<TransactionModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TransactionModelCopyWith<$Res> {
  factory $TransactionModelCopyWith(
          TransactionModel value, $Res Function(TransactionModel) then) =
      _$TransactionModelCopyWithImpl<$Res, TransactionModel>;
  @useResult
  $Res call(
      {String transactionId,
      TransactionType type,
      double amount,
      TransactionStatus status,
      String? proofImageUrl,
      String? rejectionReason,
      List<String> relatedUsers,
      String performedBy,
      String? description,
      String? fundId,
      @TimestampConverter() DateTime createdAt,
      @TimestampConverter() DateTime? updatedAt});
}

/// @nodoc
class _$TransactionModelCopyWithImpl<$Res, $Val extends TransactionModel>
    implements $TransactionModelCopyWith<$Res> {
  _$TransactionModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TransactionModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? transactionId = null,
    Object? type = null,
    Object? amount = null,
    Object? status = null,
    Object? proofImageUrl = freezed,
    Object? rejectionReason = freezed,
    Object? relatedUsers = null,
    Object? performedBy = null,
    Object? description = freezed,
    Object? fundId = freezed,
    Object? createdAt = null,
    Object? updatedAt = freezed,
  }) {
    return _then(_value.copyWith(
      transactionId: null == transactionId
          ? _value.transactionId
          : transactionId // ignore: cast_nullable_to_non_nullable
              as String,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as TransactionType,
      amount: null == amount
          ? _value.amount
          : amount // ignore: cast_nullable_to_non_nullable
              as double,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as TransactionStatus,
      proofImageUrl: freezed == proofImageUrl
          ? _value.proofImageUrl
          : proofImageUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      rejectionReason: freezed == rejectionReason
          ? _value.rejectionReason
          : rejectionReason // ignore: cast_nullable_to_non_nullable
              as String?,
      relatedUsers: null == relatedUsers
          ? _value.relatedUsers
          : relatedUsers // ignore: cast_nullable_to_non_nullable
              as List<String>,
      performedBy: null == performedBy
          ? _value.performedBy
          : performedBy // ignore: cast_nullable_to_non_nullable
              as String,
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      fundId: freezed == fundId
          ? _value.fundId
          : fundId // ignore: cast_nullable_to_non_nullable
              as String?,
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
abstract class _$$TransactionModelImplCopyWith<$Res>
    implements $TransactionModelCopyWith<$Res> {
  factory _$$TransactionModelImplCopyWith(_$TransactionModelImpl value,
          $Res Function(_$TransactionModelImpl) then) =
      __$$TransactionModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String transactionId,
      TransactionType type,
      double amount,
      TransactionStatus status,
      String? proofImageUrl,
      String? rejectionReason,
      List<String> relatedUsers,
      String performedBy,
      String? description,
      String? fundId,
      @TimestampConverter() DateTime createdAt,
      @TimestampConverter() DateTime? updatedAt});
}

/// @nodoc
class __$$TransactionModelImplCopyWithImpl<$Res>
    extends _$TransactionModelCopyWithImpl<$Res, _$TransactionModelImpl>
    implements _$$TransactionModelImplCopyWith<$Res> {
  __$$TransactionModelImplCopyWithImpl(_$TransactionModelImpl _value,
      $Res Function(_$TransactionModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of TransactionModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? transactionId = null,
    Object? type = null,
    Object? amount = null,
    Object? status = null,
    Object? proofImageUrl = freezed,
    Object? rejectionReason = freezed,
    Object? relatedUsers = null,
    Object? performedBy = null,
    Object? description = freezed,
    Object? fundId = freezed,
    Object? createdAt = null,
    Object? updatedAt = freezed,
  }) {
    return _then(_$TransactionModelImpl(
      transactionId: null == transactionId
          ? _value.transactionId
          : transactionId // ignore: cast_nullable_to_non_nullable
              as String,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as TransactionType,
      amount: null == amount
          ? _value.amount
          : amount // ignore: cast_nullable_to_non_nullable
              as double,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as TransactionStatus,
      proofImageUrl: freezed == proofImageUrl
          ? _value.proofImageUrl
          : proofImageUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      rejectionReason: freezed == rejectionReason
          ? _value.rejectionReason
          : rejectionReason // ignore: cast_nullable_to_non_nullable
              as String?,
      relatedUsers: null == relatedUsers
          ? _value._relatedUsers
          : relatedUsers // ignore: cast_nullable_to_non_nullable
              as List<String>,
      performedBy: null == performedBy
          ? _value.performedBy
          : performedBy // ignore: cast_nullable_to_non_nullable
              as String,
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      fundId: freezed == fundId
          ? _value.fundId
          : fundId // ignore: cast_nullable_to_non_nullable
              as String?,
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
class _$TransactionModelImpl implements _TransactionModel {
  const _$TransactionModelImpl(
      {required this.transactionId,
      required this.type,
      required this.amount,
      required this.status,
      this.proofImageUrl,
      this.rejectionReason,
      required final List<String> relatedUsers,
      required this.performedBy,
      this.description,
      this.fundId,
      @TimestampConverter() required this.createdAt,
      @TimestampConverter() this.updatedAt})
      : _relatedUsers = relatedUsers;

  factory _$TransactionModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$TransactionModelImplFromJson(json);

  @override
  final String transactionId;
  @override
  final TransactionType type;
  @override
  final double amount;
  @override
  final TransactionStatus status;
  @override
  final String? proofImageUrl;
// Firebase Storage URL for receipt
  @override
  final String? rejectionReason;
  final List<String> _relatedUsers;
  @override
  List<String> get relatedUsers {
    if (_relatedUsers is EqualUnmodifiableListView) return _relatedUsers;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_relatedUsers);
  }

// UIDs affected by this transaction
  @override
  final String performedBy;
// Admin UID or User UID who performed the action
  @override
  final String? description;
  @override
  final String? fundId;
// Related fund (if applicable)
  @override
  @TimestampConverter()
  final DateTime createdAt;
  @override
  @TimestampConverter()
  final DateTime? updatedAt;

  @override
  String toString() {
    return 'TransactionModel(transactionId: $transactionId, type: $type, amount: $amount, status: $status, proofImageUrl: $proofImageUrl, rejectionReason: $rejectionReason, relatedUsers: $relatedUsers, performedBy: $performedBy, description: $description, fundId: $fundId, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TransactionModelImpl &&
            (identical(other.transactionId, transactionId) ||
                other.transactionId == transactionId) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.proofImageUrl, proofImageUrl) ||
                other.proofImageUrl == proofImageUrl) &&
            (identical(other.rejectionReason, rejectionReason) ||
                other.rejectionReason == rejectionReason) &&
            const DeepCollectionEquality()
                .equals(other._relatedUsers, _relatedUsers) &&
            (identical(other.performedBy, performedBy) ||
                other.performedBy == performedBy) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.fundId, fundId) || other.fundId == fundId) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      transactionId,
      type,
      amount,
      status,
      proofImageUrl,
      rejectionReason,
      const DeepCollectionEquality().hash(_relatedUsers),
      performedBy,
      description,
      fundId,
      createdAt,
      updatedAt);

  /// Create a copy of TransactionModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TransactionModelImplCopyWith<_$TransactionModelImpl> get copyWith =>
      __$$TransactionModelImplCopyWithImpl<_$TransactionModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$TransactionModelImplToJson(
      this,
    );
  }
}

abstract class _TransactionModel implements TransactionModel {
  const factory _TransactionModel(
          {required final String transactionId,
          required final TransactionType type,
          required final double amount,
          required final TransactionStatus status,
          final String? proofImageUrl,
          final String? rejectionReason,
          required final List<String> relatedUsers,
          required final String performedBy,
          final String? description,
          final String? fundId,
          @TimestampConverter() required final DateTime createdAt,
          @TimestampConverter() final DateTime? updatedAt}) =
      _$TransactionModelImpl;

  factory _TransactionModel.fromJson(Map<String, dynamic> json) =
      _$TransactionModelImpl.fromJson;

  @override
  String get transactionId;
  @override
  TransactionType get type;
  @override
  double get amount;
  @override
  TransactionStatus get status;
  @override
  String? get proofImageUrl; // Firebase Storage URL for receipt
  @override
  String? get rejectionReason;
  @override
  List<String> get relatedUsers; // UIDs affected by this transaction
  @override
  String get performedBy; // Admin UID or User UID who performed the action
  @override
  String? get description;
  @override
  String? get fundId; // Related fund (if applicable)
  @override
  @TimestampConverter()
  DateTime get createdAt;
  @override
  @TimestampConverter()
  DateTime? get updatedAt;

  /// Create a copy of TransactionModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TransactionModelImplCopyWith<_$TransactionModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
