// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'wallet_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

LoanScheduleItemModel _$LoanScheduleItemModelFromJson(
    Map<String, dynamic> json) {
  return _LoanScheduleItemModel.fromJson(json);
}

/// @nodoc
mixin _$LoanScheduleItemModel {
  @TimestampConverter()
  DateTime get dueDate => throw _privateConstructorUsedError;
  double get amount => throw _privateConstructorUsedError;
  bool get isPaid => throw _privateConstructorUsedError;

  /// Serializes this LoanScheduleItemModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of LoanScheduleItemModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $LoanScheduleItemModelCopyWith<LoanScheduleItemModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $LoanScheduleItemModelCopyWith<$Res> {
  factory $LoanScheduleItemModelCopyWith(LoanScheduleItemModel value,
          $Res Function(LoanScheduleItemModel) then) =
      _$LoanScheduleItemModelCopyWithImpl<$Res, LoanScheduleItemModel>;
  @useResult
  $Res call(
      {@TimestampConverter() DateTime dueDate, double amount, bool isPaid});
}

/// @nodoc
class _$LoanScheduleItemModelCopyWithImpl<$Res,
        $Val extends LoanScheduleItemModel>
    implements $LoanScheduleItemModelCopyWith<$Res> {
  _$LoanScheduleItemModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of LoanScheduleItemModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? dueDate = null,
    Object? amount = null,
    Object? isPaid = null,
  }) {
    return _then(_value.copyWith(
      dueDate: null == dueDate
          ? _value.dueDate
          : dueDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      amount: null == amount
          ? _value.amount
          : amount // ignore: cast_nullable_to_non_nullable
              as double,
      isPaid: null == isPaid
          ? _value.isPaid
          : isPaid // ignore: cast_nullable_to_non_nullable
              as bool,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$LoanScheduleItemModelImplCopyWith<$Res>
    implements $LoanScheduleItemModelCopyWith<$Res> {
  factory _$$LoanScheduleItemModelImplCopyWith(
          _$LoanScheduleItemModelImpl value,
          $Res Function(_$LoanScheduleItemModelImpl) then) =
      __$$LoanScheduleItemModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@TimestampConverter() DateTime dueDate, double amount, bool isPaid});
}

/// @nodoc
class __$$LoanScheduleItemModelImplCopyWithImpl<$Res>
    extends _$LoanScheduleItemModelCopyWithImpl<$Res,
        _$LoanScheduleItemModelImpl>
    implements _$$LoanScheduleItemModelImplCopyWith<$Res> {
  __$$LoanScheduleItemModelImplCopyWithImpl(_$LoanScheduleItemModelImpl _value,
      $Res Function(_$LoanScheduleItemModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of LoanScheduleItemModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? dueDate = null,
    Object? amount = null,
    Object? isPaid = null,
  }) {
    return _then(_$LoanScheduleItemModelImpl(
      dueDate: null == dueDate
          ? _value.dueDate
          : dueDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      amount: null == amount
          ? _value.amount
          : amount // ignore: cast_nullable_to_non_nullable
              as double,
      isPaid: null == isPaid
          ? _value.isPaid
          : isPaid // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$LoanScheduleItemModelImpl implements _LoanScheduleItemModel {
  const _$LoanScheduleItemModelImpl(
      {@TimestampConverter() required this.dueDate,
      required this.amount,
      this.isPaid = false});

  factory _$LoanScheduleItemModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$LoanScheduleItemModelImplFromJson(json);

  @override
  @TimestampConverter()
  final DateTime dueDate;
  @override
  final double amount;
  @override
  @JsonKey()
  final bool isPaid;

  @override
  String toString() {
    return 'LoanScheduleItemModel(dueDate: $dueDate, amount: $amount, isPaid: $isPaid)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LoanScheduleItemModelImpl &&
            (identical(other.dueDate, dueDate) || other.dueDate == dueDate) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.isPaid, isPaid) || other.isPaid == isPaid));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, dueDate, amount, isPaid);

  /// Create a copy of LoanScheduleItemModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$LoanScheduleItemModelImplCopyWith<_$LoanScheduleItemModelImpl>
      get copyWith => __$$LoanScheduleItemModelImplCopyWithImpl<
          _$LoanScheduleItemModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$LoanScheduleItemModelImplToJson(
      this,
    );
  }
}

abstract class _LoanScheduleItemModel implements LoanScheduleItemModel {
  const factory _LoanScheduleItemModel(
      {@TimestampConverter() required final DateTime dueDate,
      required final double amount,
      final bool isPaid}) = _$LoanScheduleItemModelImpl;

  factory _LoanScheduleItemModel.fromJson(Map<String, dynamic> json) =
      _$LoanScheduleItemModelImpl.fromJson;

  @override
  @TimestampConverter()
  DateTime get dueDate;
  @override
  double get amount;
  @override
  bool get isPaid;

  /// Create a copy of LoanScheduleItemModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$LoanScheduleItemModelImplCopyWith<_$LoanScheduleItemModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}

WalletStatsModel _$WalletStatsModelFromJson(Map<String, dynamic> json) {
  return _WalletStatsModel.fromJson(json);
}

/// @nodoc
mixin _$WalletStatsModel {
  double get totalPaid => throw _privateConstructorUsedError;
  @TimestampConverter()
  DateTime? get lastPaymentDate => throw _privateConstructorUsedError;

  /// Serializes this WalletStatsModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WalletStatsModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WalletStatsModelCopyWith<WalletStatsModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WalletStatsModelCopyWith<$Res> {
  factory $WalletStatsModelCopyWith(
          WalletStatsModel value, $Res Function(WalletStatsModel) then) =
      _$WalletStatsModelCopyWithImpl<$Res, WalletStatsModel>;
  @useResult
  $Res call(
      {double totalPaid, @TimestampConverter() DateTime? lastPaymentDate});
}

/// @nodoc
class _$WalletStatsModelCopyWithImpl<$Res, $Val extends WalletStatsModel>
    implements $WalletStatsModelCopyWith<$Res> {
  _$WalletStatsModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WalletStatsModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? totalPaid = null,
    Object? lastPaymentDate = freezed,
  }) {
    return _then(_value.copyWith(
      totalPaid: null == totalPaid
          ? _value.totalPaid
          : totalPaid // ignore: cast_nullable_to_non_nullable
              as double,
      lastPaymentDate: freezed == lastPaymentDate
          ? _value.lastPaymentDate
          : lastPaymentDate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$WalletStatsModelImplCopyWith<$Res>
    implements $WalletStatsModelCopyWith<$Res> {
  factory _$$WalletStatsModelImplCopyWith(_$WalletStatsModelImpl value,
          $Res Function(_$WalletStatsModelImpl) then) =
      __$$WalletStatsModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {double totalPaid, @TimestampConverter() DateTime? lastPaymentDate});
}

/// @nodoc
class __$$WalletStatsModelImplCopyWithImpl<$Res>
    extends _$WalletStatsModelCopyWithImpl<$Res, _$WalletStatsModelImpl>
    implements _$$WalletStatsModelImplCopyWith<$Res> {
  __$$WalletStatsModelImplCopyWithImpl(_$WalletStatsModelImpl _value,
      $Res Function(_$WalletStatsModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of WalletStatsModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? totalPaid = null,
    Object? lastPaymentDate = freezed,
  }) {
    return _then(_$WalletStatsModelImpl(
      totalPaid: null == totalPaid
          ? _value.totalPaid
          : totalPaid // ignore: cast_nullable_to_non_nullable
              as double,
      lastPaymentDate: freezed == lastPaymentDate
          ? _value.lastPaymentDate
          : lastPaymentDate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$WalletStatsModelImpl implements _WalletStatsModel {
  const _$WalletStatsModelImpl(
      {this.totalPaid = 0.0, @TimestampConverter() this.lastPaymentDate});

  factory _$WalletStatsModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$WalletStatsModelImplFromJson(json);

  @override
  @JsonKey()
  final double totalPaid;
  @override
  @TimestampConverter()
  final DateTime? lastPaymentDate;

  @override
  String toString() {
    return 'WalletStatsModel(totalPaid: $totalPaid, lastPaymentDate: $lastPaymentDate)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WalletStatsModelImpl &&
            (identical(other.totalPaid, totalPaid) ||
                other.totalPaid == totalPaid) &&
            (identical(other.lastPaymentDate, lastPaymentDate) ||
                other.lastPaymentDate == lastPaymentDate));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, totalPaid, lastPaymentDate);

  /// Create a copy of WalletStatsModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WalletStatsModelImplCopyWith<_$WalletStatsModelImpl> get copyWith =>
      __$$WalletStatsModelImplCopyWithImpl<_$WalletStatsModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WalletStatsModelImplToJson(
      this,
    );
  }
}

abstract class _WalletStatsModel implements WalletStatsModel {
  const factory _WalletStatsModel(
          {final double totalPaid,
          @TimestampConverter() final DateTime? lastPaymentDate}) =
      _$WalletStatsModelImpl;

  factory _WalletStatsModel.fromJson(Map<String, dynamic> json) =
      _$WalletStatsModelImpl.fromJson;

  @override
  double get totalPaid;
  @override
  @TimestampConverter()
  DateTime? get lastPaymentDate;

  /// Create a copy of WalletStatsModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WalletStatsModelImplCopyWith<_$WalletStatsModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

WalletModel _$WalletModelFromJson(Map<String, dynamic> json) {
  return _WalletModel.fromJson(json);
}

/// @nodoc
mixin _$WalletModel {
  String get fundId => throw _privateConstructorUsedError;
  double get balance => throw _privateConstructorUsedError;
  double get loanDebt => throw _privateConstructorUsedError;
  WalletStatus get status => throw _privateConstructorUsedError;
  List<LoanScheduleItemModel> get loanSchedule =>
      throw _privateConstructorUsedError;
  WalletStatsModel get stats => throw _privateConstructorUsedError;

  /// Serializes this WalletModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WalletModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WalletModelCopyWith<WalletModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WalletModelCopyWith<$Res> {
  factory $WalletModelCopyWith(
          WalletModel value, $Res Function(WalletModel) then) =
      _$WalletModelCopyWithImpl<$Res, WalletModel>;
  @useResult
  $Res call(
      {String fundId,
      double balance,
      double loanDebt,
      WalletStatus status,
      List<LoanScheduleItemModel> loanSchedule,
      WalletStatsModel stats});

  $WalletStatsModelCopyWith<$Res> get stats;
}

/// @nodoc
class _$WalletModelCopyWithImpl<$Res, $Val extends WalletModel>
    implements $WalletModelCopyWith<$Res> {
  _$WalletModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WalletModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? fundId = null,
    Object? balance = null,
    Object? loanDebt = null,
    Object? status = null,
    Object? loanSchedule = null,
    Object? stats = null,
  }) {
    return _then(_value.copyWith(
      fundId: null == fundId
          ? _value.fundId
          : fundId // ignore: cast_nullable_to_non_nullable
              as String,
      balance: null == balance
          ? _value.balance
          : balance // ignore: cast_nullable_to_non_nullable
              as double,
      loanDebt: null == loanDebt
          ? _value.loanDebt
          : loanDebt // ignore: cast_nullable_to_non_nullable
              as double,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as WalletStatus,
      loanSchedule: null == loanSchedule
          ? _value.loanSchedule
          : loanSchedule // ignore: cast_nullable_to_non_nullable
              as List<LoanScheduleItemModel>,
      stats: null == stats
          ? _value.stats
          : stats // ignore: cast_nullable_to_non_nullable
              as WalletStatsModel,
    ) as $Val);
  }

  /// Create a copy of WalletModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $WalletStatsModelCopyWith<$Res> get stats {
    return $WalletStatsModelCopyWith<$Res>(_value.stats, (value) {
      return _then(_value.copyWith(stats: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$WalletModelImplCopyWith<$Res>
    implements $WalletModelCopyWith<$Res> {
  factory _$$WalletModelImplCopyWith(
          _$WalletModelImpl value, $Res Function(_$WalletModelImpl) then) =
      __$$WalletModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String fundId,
      double balance,
      double loanDebt,
      WalletStatus status,
      List<LoanScheduleItemModel> loanSchedule,
      WalletStatsModel stats});

  @override
  $WalletStatsModelCopyWith<$Res> get stats;
}

/// @nodoc
class __$$WalletModelImplCopyWithImpl<$Res>
    extends _$WalletModelCopyWithImpl<$Res, _$WalletModelImpl>
    implements _$$WalletModelImplCopyWith<$Res> {
  __$$WalletModelImplCopyWithImpl(
      _$WalletModelImpl _value, $Res Function(_$WalletModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of WalletModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? fundId = null,
    Object? balance = null,
    Object? loanDebt = null,
    Object? status = null,
    Object? loanSchedule = null,
    Object? stats = null,
  }) {
    return _then(_$WalletModelImpl(
      fundId: null == fundId
          ? _value.fundId
          : fundId // ignore: cast_nullable_to_non_nullable
              as String,
      balance: null == balance
          ? _value.balance
          : balance // ignore: cast_nullable_to_non_nullable
              as double,
      loanDebt: null == loanDebt
          ? _value.loanDebt
          : loanDebt // ignore: cast_nullable_to_non_nullable
              as double,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as WalletStatus,
      loanSchedule: null == loanSchedule
          ? _value._loanSchedule
          : loanSchedule // ignore: cast_nullable_to_non_nullable
              as List<LoanScheduleItemModel>,
      stats: null == stats
          ? _value.stats
          : stats // ignore: cast_nullable_to_non_nullable
              as WalletStatsModel,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$WalletModelImpl implements _WalletModel {
  const _$WalletModelImpl(
      {required this.fundId,
      this.balance = 0.0,
      this.loanDebt = 0.0,
      this.status = WalletStatus.active,
      final List<LoanScheduleItemModel> loanSchedule = const [],
      required this.stats})
      : _loanSchedule = loanSchedule;

  factory _$WalletModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$WalletModelImplFromJson(json);

  @override
  final String fundId;
  @override
  @JsonKey()
  final double balance;
  @override
  @JsonKey()
  final double loanDebt;
  @override
  @JsonKey()
  final WalletStatus status;
  final List<LoanScheduleItemModel> _loanSchedule;
  @override
  @JsonKey()
  List<LoanScheduleItemModel> get loanSchedule {
    if (_loanSchedule is EqualUnmodifiableListView) return _loanSchedule;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_loanSchedule);
  }

  @override
  final WalletStatsModel stats;

  @override
  String toString() {
    return 'WalletModel(fundId: $fundId, balance: $balance, loanDebt: $loanDebt, status: $status, loanSchedule: $loanSchedule, stats: $stats)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WalletModelImpl &&
            (identical(other.fundId, fundId) || other.fundId == fundId) &&
            (identical(other.balance, balance) || other.balance == balance) &&
            (identical(other.loanDebt, loanDebt) ||
                other.loanDebt == loanDebt) &&
            (identical(other.status, status) || other.status == status) &&
            const DeepCollectionEquality()
                .equals(other._loanSchedule, _loanSchedule) &&
            (identical(other.stats, stats) || other.stats == stats));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, fundId, balance, loanDebt,
      status, const DeepCollectionEquality().hash(_loanSchedule), stats);

  /// Create a copy of WalletModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WalletModelImplCopyWith<_$WalletModelImpl> get copyWith =>
      __$$WalletModelImplCopyWithImpl<_$WalletModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WalletModelImplToJson(
      this,
    );
  }
}

abstract class _WalletModel implements WalletModel {
  const factory _WalletModel(
      {required final String fundId,
      final double balance,
      final double loanDebt,
      final WalletStatus status,
      final List<LoanScheduleItemModel> loanSchedule,
      required final WalletStatsModel stats}) = _$WalletModelImpl;

  factory _WalletModel.fromJson(Map<String, dynamic> json) =
      _$WalletModelImpl.fromJson;

  @override
  String get fundId;
  @override
  double get balance;
  @override
  double get loanDebt;
  @override
  WalletStatus get status;
  @override
  List<LoanScheduleItemModel> get loanSchedule;
  @override
  WalletStatsModel get stats;

  /// Create a copy of WalletModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WalletModelImplCopyWith<_$WalletModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
