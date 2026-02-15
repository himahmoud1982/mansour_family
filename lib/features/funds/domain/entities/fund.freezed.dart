// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'fund.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$FundConfig {
  /// Whether this fund allows lending to members
  bool get canLend => throw _privateConstructorUsedError;

  /// Whether this fund has mandatory monthly fees
  bool get hasMandatoryFee => throw _privateConstructorUsedError;

  /// Whether this fund accepts donations
  bool get allowDonations => throw _privateConstructorUsedError;

  /// Whether loans from this fund require a guarantor
  bool get requiresGuarantor => throw _privateConstructorUsedError;

  /// Whether this fund distributes profits to members
  bool get distributesProfits => throw _privateConstructorUsedError;

  /// Number of consecutive months of contributions required for loan eligibility
  /// null means loans are not available regardless of canLend setting
  int? get loanEligibilityMonths => throw _privateConstructorUsedError;

  /// Create a copy of FundConfig
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $FundConfigCopyWith<FundConfig> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $FundConfigCopyWith<$Res> {
  factory $FundConfigCopyWith(
          FundConfig value, $Res Function(FundConfig) then) =
      _$FundConfigCopyWithImpl<$Res, FundConfig>;
  @useResult
  $Res call(
      {bool canLend,
      bool hasMandatoryFee,
      bool allowDonations,
      bool requiresGuarantor,
      bool distributesProfits,
      int? loanEligibilityMonths});
}

/// @nodoc
class _$FundConfigCopyWithImpl<$Res, $Val extends FundConfig>
    implements $FundConfigCopyWith<$Res> {
  _$FundConfigCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of FundConfig
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? canLend = null,
    Object? hasMandatoryFee = null,
    Object? allowDonations = null,
    Object? requiresGuarantor = null,
    Object? distributesProfits = null,
    Object? loanEligibilityMonths = freezed,
  }) {
    return _then(_value.copyWith(
      canLend: null == canLend
          ? _value.canLend
          : canLend // ignore: cast_nullable_to_non_nullable
              as bool,
      hasMandatoryFee: null == hasMandatoryFee
          ? _value.hasMandatoryFee
          : hasMandatoryFee // ignore: cast_nullable_to_non_nullable
              as bool,
      allowDonations: null == allowDonations
          ? _value.allowDonations
          : allowDonations // ignore: cast_nullable_to_non_nullable
              as bool,
      requiresGuarantor: null == requiresGuarantor
          ? _value.requiresGuarantor
          : requiresGuarantor // ignore: cast_nullable_to_non_nullable
              as bool,
      distributesProfits: null == distributesProfits
          ? _value.distributesProfits
          : distributesProfits // ignore: cast_nullable_to_non_nullable
              as bool,
      loanEligibilityMonths: freezed == loanEligibilityMonths
          ? _value.loanEligibilityMonths
          : loanEligibilityMonths // ignore: cast_nullable_to_non_nullable
              as int?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$FundConfigImplCopyWith<$Res>
    implements $FundConfigCopyWith<$Res> {
  factory _$$FundConfigImplCopyWith(
          _$FundConfigImpl value, $Res Function(_$FundConfigImpl) then) =
      __$$FundConfigImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {bool canLend,
      bool hasMandatoryFee,
      bool allowDonations,
      bool requiresGuarantor,
      bool distributesProfits,
      int? loanEligibilityMonths});
}

/// @nodoc
class __$$FundConfigImplCopyWithImpl<$Res>
    extends _$FundConfigCopyWithImpl<$Res, _$FundConfigImpl>
    implements _$$FundConfigImplCopyWith<$Res> {
  __$$FundConfigImplCopyWithImpl(
      _$FundConfigImpl _value, $Res Function(_$FundConfigImpl) _then)
      : super(_value, _then);

  /// Create a copy of FundConfig
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? canLend = null,
    Object? hasMandatoryFee = null,
    Object? allowDonations = null,
    Object? requiresGuarantor = null,
    Object? distributesProfits = null,
    Object? loanEligibilityMonths = freezed,
  }) {
    return _then(_$FundConfigImpl(
      canLend: null == canLend
          ? _value.canLend
          : canLend // ignore: cast_nullable_to_non_nullable
              as bool,
      hasMandatoryFee: null == hasMandatoryFee
          ? _value.hasMandatoryFee
          : hasMandatoryFee // ignore: cast_nullable_to_non_nullable
              as bool,
      allowDonations: null == allowDonations
          ? _value.allowDonations
          : allowDonations // ignore: cast_nullable_to_non_nullable
              as bool,
      requiresGuarantor: null == requiresGuarantor
          ? _value.requiresGuarantor
          : requiresGuarantor // ignore: cast_nullable_to_non_nullable
              as bool,
      distributesProfits: null == distributesProfits
          ? _value.distributesProfits
          : distributesProfits // ignore: cast_nullable_to_non_nullable
              as bool,
      loanEligibilityMonths: freezed == loanEligibilityMonths
          ? _value.loanEligibilityMonths
          : loanEligibilityMonths // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

/// @nodoc

class _$FundConfigImpl implements _FundConfig {
  const _$FundConfigImpl(
      {this.canLend = false,
      this.hasMandatoryFee = false,
      this.allowDonations = true,
      this.requiresGuarantor = false,
      this.distributesProfits = false,
      this.loanEligibilityMonths});

  /// Whether this fund allows lending to members
  @override
  @JsonKey()
  final bool canLend;

  /// Whether this fund has mandatory monthly fees
  @override
  @JsonKey()
  final bool hasMandatoryFee;

  /// Whether this fund accepts donations
  @override
  @JsonKey()
  final bool allowDonations;

  /// Whether loans from this fund require a guarantor
  @override
  @JsonKey()
  final bool requiresGuarantor;

  /// Whether this fund distributes profits to members
  @override
  @JsonKey()
  final bool distributesProfits;

  /// Number of consecutive months of contributions required for loan eligibility
  /// null means loans are not available regardless of canLend setting
  @override
  final int? loanEligibilityMonths;

  @override
  String toString() {
    return 'FundConfig(canLend: $canLend, hasMandatoryFee: $hasMandatoryFee, allowDonations: $allowDonations, requiresGuarantor: $requiresGuarantor, distributesProfits: $distributesProfits, loanEligibilityMonths: $loanEligibilityMonths)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FundConfigImpl &&
            (identical(other.canLend, canLend) || other.canLend == canLend) &&
            (identical(other.hasMandatoryFee, hasMandatoryFee) ||
                other.hasMandatoryFee == hasMandatoryFee) &&
            (identical(other.allowDonations, allowDonations) ||
                other.allowDonations == allowDonations) &&
            (identical(other.requiresGuarantor, requiresGuarantor) ||
                other.requiresGuarantor == requiresGuarantor) &&
            (identical(other.distributesProfits, distributesProfits) ||
                other.distributesProfits == distributesProfits) &&
            (identical(other.loanEligibilityMonths, loanEligibilityMonths) ||
                other.loanEligibilityMonths == loanEligibilityMonths));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      canLend,
      hasMandatoryFee,
      allowDonations,
      requiresGuarantor,
      distributesProfits,
      loanEligibilityMonths);

  /// Create a copy of FundConfig
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$FundConfigImplCopyWith<_$FundConfigImpl> get copyWith =>
      __$$FundConfigImplCopyWithImpl<_$FundConfigImpl>(this, _$identity);
}

abstract class _FundConfig implements FundConfig {
  const factory _FundConfig(
      {final bool canLend,
      final bool hasMandatoryFee,
      final bool allowDonations,
      final bool requiresGuarantor,
      final bool distributesProfits,
      final int? loanEligibilityMonths}) = _$FundConfigImpl;

  /// Whether this fund allows lending to members
  @override
  bool get canLend;

  /// Whether this fund has mandatory monthly fees
  @override
  bool get hasMandatoryFee;

  /// Whether this fund accepts donations
  @override
  bool get allowDonations;

  /// Whether loans from this fund require a guarantor
  @override
  bool get requiresGuarantor;

  /// Whether this fund distributes profits to members
  @override
  bool get distributesProfits;

  /// Number of consecutive months of contributions required for loan eligibility
  /// null means loans are not available regardless of canLend setting
  @override
  int? get loanEligibilityMonths;

  /// Create a copy of FundConfig
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$FundConfigImplCopyWith<_$FundConfigImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$FundManifest {
  /// The reason why this fund was created
  String get creationReason => throw _privateConstructorUsedError;

  /// List of goals this fund aims to achieve
  List<String> get goals => throw _privateConstructorUsedError;

  /// List of resolutions or decisions made about this fund
  List<String> get resolutions => throw _privateConstructorUsedError;

  /// Create a copy of FundManifest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $FundManifestCopyWith<FundManifest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $FundManifestCopyWith<$Res> {
  factory $FundManifestCopyWith(
          FundManifest value, $Res Function(FundManifest) then) =
      _$FundManifestCopyWithImpl<$Res, FundManifest>;
  @useResult
  $Res call(
      {String creationReason, List<String> goals, List<String> resolutions});
}

/// @nodoc
class _$FundManifestCopyWithImpl<$Res, $Val extends FundManifest>
    implements $FundManifestCopyWith<$Res> {
  _$FundManifestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of FundManifest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? creationReason = null,
    Object? goals = null,
    Object? resolutions = null,
  }) {
    return _then(_value.copyWith(
      creationReason: null == creationReason
          ? _value.creationReason
          : creationReason // ignore: cast_nullable_to_non_nullable
              as String,
      goals: null == goals
          ? _value.goals
          : goals // ignore: cast_nullable_to_non_nullable
              as List<String>,
      resolutions: null == resolutions
          ? _value.resolutions
          : resolutions // ignore: cast_nullable_to_non_nullable
              as List<String>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$FundManifestImplCopyWith<$Res>
    implements $FundManifestCopyWith<$Res> {
  factory _$$FundManifestImplCopyWith(
          _$FundManifestImpl value, $Res Function(_$FundManifestImpl) then) =
      __$$FundManifestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String creationReason, List<String> goals, List<String> resolutions});
}

/// @nodoc
class __$$FundManifestImplCopyWithImpl<$Res>
    extends _$FundManifestCopyWithImpl<$Res, _$FundManifestImpl>
    implements _$$FundManifestImplCopyWith<$Res> {
  __$$FundManifestImplCopyWithImpl(
      _$FundManifestImpl _value, $Res Function(_$FundManifestImpl) _then)
      : super(_value, _then);

  /// Create a copy of FundManifest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? creationReason = null,
    Object? goals = null,
    Object? resolutions = null,
  }) {
    return _then(_$FundManifestImpl(
      creationReason: null == creationReason
          ? _value.creationReason
          : creationReason // ignore: cast_nullable_to_non_nullable
              as String,
      goals: null == goals
          ? _value._goals
          : goals // ignore: cast_nullable_to_non_nullable
              as List<String>,
      resolutions: null == resolutions
          ? _value._resolutions
          : resolutions // ignore: cast_nullable_to_non_nullable
              as List<String>,
    ));
  }
}

/// @nodoc

class _$FundManifestImpl implements _FundManifest {
  const _$FundManifestImpl(
      {required this.creationReason,
      final List<String> goals = const [],
      final List<String> resolutions = const []})
      : _goals = goals,
        _resolutions = resolutions;

  /// The reason why this fund was created
  @override
  final String creationReason;

  /// List of goals this fund aims to achieve
  final List<String> _goals;

  /// List of goals this fund aims to achieve
  @override
  @JsonKey()
  List<String> get goals {
    if (_goals is EqualUnmodifiableListView) return _goals;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_goals);
  }

  /// List of resolutions or decisions made about this fund
  final List<String> _resolutions;

  /// List of resolutions or decisions made about this fund
  @override
  @JsonKey()
  List<String> get resolutions {
    if (_resolutions is EqualUnmodifiableListView) return _resolutions;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_resolutions);
  }

  @override
  String toString() {
    return 'FundManifest(creationReason: $creationReason, goals: $goals, resolutions: $resolutions)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FundManifestImpl &&
            (identical(other.creationReason, creationReason) ||
                other.creationReason == creationReason) &&
            const DeepCollectionEquality().equals(other._goals, _goals) &&
            const DeepCollectionEquality()
                .equals(other._resolutions, _resolutions));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      creationReason,
      const DeepCollectionEquality().hash(_goals),
      const DeepCollectionEquality().hash(_resolutions));

  /// Create a copy of FundManifest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$FundManifestImplCopyWith<_$FundManifestImpl> get copyWith =>
      __$$FundManifestImplCopyWithImpl<_$FundManifestImpl>(this, _$identity);
}

abstract class _FundManifest implements FundManifest {
  const factory _FundManifest(
      {required final String creationReason,
      final List<String> goals,
      final List<String> resolutions}) = _$FundManifestImpl;

  /// The reason why this fund was created
  @override
  String get creationReason;

  /// List of goals this fund aims to achieve
  @override
  List<String> get goals;

  /// List of resolutions or decisions made about this fund
  @override
  List<String> get resolutions;

  /// Create a copy of FundManifest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$FundManifestImplCopyWith<_$FundManifestImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$FundDetails {
  MultilingualNameModel get name => throw _privateConstructorUsedError;
  String get description => throw _privateConstructorUsedError;

  /// Create a copy of FundDetails
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $FundDetailsCopyWith<FundDetails> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $FundDetailsCopyWith<$Res> {
  factory $FundDetailsCopyWith(
          FundDetails value, $Res Function(FundDetails) then) =
      _$FundDetailsCopyWithImpl<$Res, FundDetails>;
  @useResult
  $Res call({MultilingualNameModel name, String description});

  $MultilingualNameModelCopyWith<$Res> get name;
}

/// @nodoc
class _$FundDetailsCopyWithImpl<$Res, $Val extends FundDetails>
    implements $FundDetailsCopyWith<$Res> {
  _$FundDetailsCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of FundDetails
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? description = null,
  }) {
    return _then(_value.copyWith(
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as MultilingualNameModel,
      description: null == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }

  /// Create a copy of FundDetails
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $MultilingualNameModelCopyWith<$Res> get name {
    return $MultilingualNameModelCopyWith<$Res>(_value.name, (value) {
      return _then(_value.copyWith(name: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$FundDetailsImplCopyWith<$Res>
    implements $FundDetailsCopyWith<$Res> {
  factory _$$FundDetailsImplCopyWith(
          _$FundDetailsImpl value, $Res Function(_$FundDetailsImpl) then) =
      __$$FundDetailsImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({MultilingualNameModel name, String description});

  @override
  $MultilingualNameModelCopyWith<$Res> get name;
}

/// @nodoc
class __$$FundDetailsImplCopyWithImpl<$Res>
    extends _$FundDetailsCopyWithImpl<$Res, _$FundDetailsImpl>
    implements _$$FundDetailsImplCopyWith<$Res> {
  __$$FundDetailsImplCopyWithImpl(
      _$FundDetailsImpl _value, $Res Function(_$FundDetailsImpl) _then)
      : super(_value, _then);

  /// Create a copy of FundDetails
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? description = null,
  }) {
    return _then(_$FundDetailsImpl(
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as MultilingualNameModel,
      description: null == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$FundDetailsImpl implements _FundDetails {
  const _$FundDetailsImpl({required this.name, required this.description});

  @override
  final MultilingualNameModel name;
  @override
  final String description;

  @override
  String toString() {
    return 'FundDetails(name: $name, description: $description)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FundDetailsImpl &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.description, description) ||
                other.description == description));
  }

  @override
  int get hashCode => Object.hash(runtimeType, name, description);

  /// Create a copy of FundDetails
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$FundDetailsImplCopyWith<_$FundDetailsImpl> get copyWith =>
      __$$FundDetailsImplCopyWithImpl<_$FundDetailsImpl>(this, _$identity);
}

abstract class _FundDetails implements FundDetails {
  const factory _FundDetails(
      {required final MultilingualNameModel name,
      required final String description}) = _$FundDetailsImpl;

  @override
  MultilingualNameModel get name;
  @override
  String get description;

  /// Create a copy of FundDetails
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$FundDetailsImplCopyWith<_$FundDetailsImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$FundRules {
  double get monthlyFee => throw _privateConstructorUsedError;
  int get penaltyMonthsLimit => throw _privateConstructorUsedError;

  /// Create a copy of FundRules
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $FundRulesCopyWith<FundRules> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $FundRulesCopyWith<$Res> {
  factory $FundRulesCopyWith(FundRules value, $Res Function(FundRules) then) =
      _$FundRulesCopyWithImpl<$Res, FundRules>;
  @useResult
  $Res call({double monthlyFee, int penaltyMonthsLimit});
}

/// @nodoc
class _$FundRulesCopyWithImpl<$Res, $Val extends FundRules>
    implements $FundRulesCopyWith<$Res> {
  _$FundRulesCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of FundRules
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? monthlyFee = null,
    Object? penaltyMonthsLimit = null,
  }) {
    return _then(_value.copyWith(
      monthlyFee: null == monthlyFee
          ? _value.monthlyFee
          : monthlyFee // ignore: cast_nullable_to_non_nullable
              as double,
      penaltyMonthsLimit: null == penaltyMonthsLimit
          ? _value.penaltyMonthsLimit
          : penaltyMonthsLimit // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$FundRulesImplCopyWith<$Res>
    implements $FundRulesCopyWith<$Res> {
  factory _$$FundRulesImplCopyWith(
          _$FundRulesImpl value, $Res Function(_$FundRulesImpl) then) =
      __$$FundRulesImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({double monthlyFee, int penaltyMonthsLimit});
}

/// @nodoc
class __$$FundRulesImplCopyWithImpl<$Res>
    extends _$FundRulesCopyWithImpl<$Res, _$FundRulesImpl>
    implements _$$FundRulesImplCopyWith<$Res> {
  __$$FundRulesImplCopyWithImpl(
      _$FundRulesImpl _value, $Res Function(_$FundRulesImpl) _then)
      : super(_value, _then);

  /// Create a copy of FundRules
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? monthlyFee = null,
    Object? penaltyMonthsLimit = null,
  }) {
    return _then(_$FundRulesImpl(
      monthlyFee: null == monthlyFee
          ? _value.monthlyFee
          : monthlyFee // ignore: cast_nullable_to_non_nullable
              as double,
      penaltyMonthsLimit: null == penaltyMonthsLimit
          ? _value.penaltyMonthsLimit
          : penaltyMonthsLimit // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class _$FundRulesImpl implements _FundRules {
  const _$FundRulesImpl(
      {required this.monthlyFee, this.penaltyMonthsLimit = 3});

  @override
  final double monthlyFee;
  @override
  @JsonKey()
  final int penaltyMonthsLimit;

  @override
  String toString() {
    return 'FundRules(monthlyFee: $monthlyFee, penaltyMonthsLimit: $penaltyMonthsLimit)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FundRulesImpl &&
            (identical(other.monthlyFee, monthlyFee) ||
                other.monthlyFee == monthlyFee) &&
            (identical(other.penaltyMonthsLimit, penaltyMonthsLimit) ||
                other.penaltyMonthsLimit == penaltyMonthsLimit));
  }

  @override
  int get hashCode => Object.hash(runtimeType, monthlyFee, penaltyMonthsLimit);

  /// Create a copy of FundRules
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$FundRulesImplCopyWith<_$FundRulesImpl> get copyWith =>
      __$$FundRulesImplCopyWithImpl<_$FundRulesImpl>(this, _$identity);
}

abstract class _FundRules implements FundRules {
  const factory _FundRules(
      {required final double monthlyFee,
      final int penaltyMonthsLimit}) = _$FundRulesImpl;

  @override
  double get monthlyFee;
  @override
  int get penaltyMonthsLimit;

  /// Create a copy of FundRules
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$FundRulesImplCopyWith<_$FundRulesImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$FundFinancials {
  double get totalBalance => throw _privateConstructorUsedError;
  double get totalDebt => throw _privateConstructorUsedError;
  double? get goalAmount => throw _privateConstructorUsedError;

  /// Create a copy of FundFinancials
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $FundFinancialsCopyWith<FundFinancials> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $FundFinancialsCopyWith<$Res> {
  factory $FundFinancialsCopyWith(
          FundFinancials value, $Res Function(FundFinancials) then) =
      _$FundFinancialsCopyWithImpl<$Res, FundFinancials>;
  @useResult
  $Res call({double totalBalance, double totalDebt, double? goalAmount});
}

/// @nodoc
class _$FundFinancialsCopyWithImpl<$Res, $Val extends FundFinancials>
    implements $FundFinancialsCopyWith<$Res> {
  _$FundFinancialsCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of FundFinancials
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? totalBalance = null,
    Object? totalDebt = null,
    Object? goalAmount = freezed,
  }) {
    return _then(_value.copyWith(
      totalBalance: null == totalBalance
          ? _value.totalBalance
          : totalBalance // ignore: cast_nullable_to_non_nullable
              as double,
      totalDebt: null == totalDebt
          ? _value.totalDebt
          : totalDebt // ignore: cast_nullable_to_non_nullable
              as double,
      goalAmount: freezed == goalAmount
          ? _value.goalAmount
          : goalAmount // ignore: cast_nullable_to_non_nullable
              as double?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$FundFinancialsImplCopyWith<$Res>
    implements $FundFinancialsCopyWith<$Res> {
  factory _$$FundFinancialsImplCopyWith(_$FundFinancialsImpl value,
          $Res Function(_$FundFinancialsImpl) then) =
      __$$FundFinancialsImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({double totalBalance, double totalDebt, double? goalAmount});
}

/// @nodoc
class __$$FundFinancialsImplCopyWithImpl<$Res>
    extends _$FundFinancialsCopyWithImpl<$Res, _$FundFinancialsImpl>
    implements _$$FundFinancialsImplCopyWith<$Res> {
  __$$FundFinancialsImplCopyWithImpl(
      _$FundFinancialsImpl _value, $Res Function(_$FundFinancialsImpl) _then)
      : super(_value, _then);

  /// Create a copy of FundFinancials
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? totalBalance = null,
    Object? totalDebt = null,
    Object? goalAmount = freezed,
  }) {
    return _then(_$FundFinancialsImpl(
      totalBalance: null == totalBalance
          ? _value.totalBalance
          : totalBalance // ignore: cast_nullable_to_non_nullable
              as double,
      totalDebt: null == totalDebt
          ? _value.totalDebt
          : totalDebt // ignore: cast_nullable_to_non_nullable
              as double,
      goalAmount: freezed == goalAmount
          ? _value.goalAmount
          : goalAmount // ignore: cast_nullable_to_non_nullable
              as double?,
    ));
  }
}

/// @nodoc

class _$FundFinancialsImpl implements _FundFinancials {
  const _$FundFinancialsImpl(
      {this.totalBalance = 0.0, this.totalDebt = 0.0, this.goalAmount});

  @override
  @JsonKey()
  final double totalBalance;
  @override
  @JsonKey()
  final double totalDebt;
  @override
  final double? goalAmount;

  @override
  String toString() {
    return 'FundFinancials(totalBalance: $totalBalance, totalDebt: $totalDebt, goalAmount: $goalAmount)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FundFinancialsImpl &&
            (identical(other.totalBalance, totalBalance) ||
                other.totalBalance == totalBalance) &&
            (identical(other.totalDebt, totalDebt) ||
                other.totalDebt == totalDebt) &&
            (identical(other.goalAmount, goalAmount) ||
                other.goalAmount == goalAmount));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, totalBalance, totalDebt, goalAmount);

  /// Create a copy of FundFinancials
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$FundFinancialsImplCopyWith<_$FundFinancialsImpl> get copyWith =>
      __$$FundFinancialsImplCopyWithImpl<_$FundFinancialsImpl>(
          this, _$identity);
}

abstract class _FundFinancials implements FundFinancials {
  const factory _FundFinancials(
      {final double totalBalance,
      final double totalDebt,
      final double? goalAmount}) = _$FundFinancialsImpl;

  @override
  double get totalBalance;
  @override
  double get totalDebt;
  @override
  double? get goalAmount;

  /// Create a copy of FundFinancials
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$FundFinancialsImplCopyWith<_$FundFinancialsImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$Fund {
  String get fundId => throw _privateConstructorUsedError;
  FundDetails get details => throw _privateConstructorUsedError;
  FundConfig get config => throw _privateConstructorUsedError;
  FundRules get rules => throw _privateConstructorUsedError;
  FundFinancials get financials => throw _privateConstructorUsedError;
  FundManifest? get manifest => throw _privateConstructorUsedError;

  /// Create a copy of Fund
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $FundCopyWith<Fund> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $FundCopyWith<$Res> {
  factory $FundCopyWith(Fund value, $Res Function(Fund) then) =
      _$FundCopyWithImpl<$Res, Fund>;
  @useResult
  $Res call(
      {String fundId,
      FundDetails details,
      FundConfig config,
      FundRules rules,
      FundFinancials financials,
      FundManifest? manifest});

  $FundDetailsCopyWith<$Res> get details;
  $FundConfigCopyWith<$Res> get config;
  $FundRulesCopyWith<$Res> get rules;
  $FundFinancialsCopyWith<$Res> get financials;
  $FundManifestCopyWith<$Res>? get manifest;
}

/// @nodoc
class _$FundCopyWithImpl<$Res, $Val extends Fund>
    implements $FundCopyWith<$Res> {
  _$FundCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Fund
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? fundId = null,
    Object? details = null,
    Object? config = null,
    Object? rules = null,
    Object? financials = null,
    Object? manifest = freezed,
  }) {
    return _then(_value.copyWith(
      fundId: null == fundId
          ? _value.fundId
          : fundId // ignore: cast_nullable_to_non_nullable
              as String,
      details: null == details
          ? _value.details
          : details // ignore: cast_nullable_to_non_nullable
              as FundDetails,
      config: null == config
          ? _value.config
          : config // ignore: cast_nullable_to_non_nullable
              as FundConfig,
      rules: null == rules
          ? _value.rules
          : rules // ignore: cast_nullable_to_non_nullable
              as FundRules,
      financials: null == financials
          ? _value.financials
          : financials // ignore: cast_nullable_to_non_nullable
              as FundFinancials,
      manifest: freezed == manifest
          ? _value.manifest
          : manifest // ignore: cast_nullable_to_non_nullable
              as FundManifest?,
    ) as $Val);
  }

  /// Create a copy of Fund
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $FundDetailsCopyWith<$Res> get details {
    return $FundDetailsCopyWith<$Res>(_value.details, (value) {
      return _then(_value.copyWith(details: value) as $Val);
    });
  }

  /// Create a copy of Fund
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $FundConfigCopyWith<$Res> get config {
    return $FundConfigCopyWith<$Res>(_value.config, (value) {
      return _then(_value.copyWith(config: value) as $Val);
    });
  }

  /// Create a copy of Fund
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $FundRulesCopyWith<$Res> get rules {
    return $FundRulesCopyWith<$Res>(_value.rules, (value) {
      return _then(_value.copyWith(rules: value) as $Val);
    });
  }

  /// Create a copy of Fund
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $FundFinancialsCopyWith<$Res> get financials {
    return $FundFinancialsCopyWith<$Res>(_value.financials, (value) {
      return _then(_value.copyWith(financials: value) as $Val);
    });
  }

  /// Create a copy of Fund
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $FundManifestCopyWith<$Res>? get manifest {
    if (_value.manifest == null) {
      return null;
    }

    return $FundManifestCopyWith<$Res>(_value.manifest!, (value) {
      return _then(_value.copyWith(manifest: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$FundImplCopyWith<$Res> implements $FundCopyWith<$Res> {
  factory _$$FundImplCopyWith(
          _$FundImpl value, $Res Function(_$FundImpl) then) =
      __$$FundImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String fundId,
      FundDetails details,
      FundConfig config,
      FundRules rules,
      FundFinancials financials,
      FundManifest? manifest});

  @override
  $FundDetailsCopyWith<$Res> get details;
  @override
  $FundConfigCopyWith<$Res> get config;
  @override
  $FundRulesCopyWith<$Res> get rules;
  @override
  $FundFinancialsCopyWith<$Res> get financials;
  @override
  $FundManifestCopyWith<$Res>? get manifest;
}

/// @nodoc
class __$$FundImplCopyWithImpl<$Res>
    extends _$FundCopyWithImpl<$Res, _$FundImpl>
    implements _$$FundImplCopyWith<$Res> {
  __$$FundImplCopyWithImpl(_$FundImpl _value, $Res Function(_$FundImpl) _then)
      : super(_value, _then);

  /// Create a copy of Fund
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? fundId = null,
    Object? details = null,
    Object? config = null,
    Object? rules = null,
    Object? financials = null,
    Object? manifest = freezed,
  }) {
    return _then(_$FundImpl(
      fundId: null == fundId
          ? _value.fundId
          : fundId // ignore: cast_nullable_to_non_nullable
              as String,
      details: null == details
          ? _value.details
          : details // ignore: cast_nullable_to_non_nullable
              as FundDetails,
      config: null == config
          ? _value.config
          : config // ignore: cast_nullable_to_non_nullable
              as FundConfig,
      rules: null == rules
          ? _value.rules
          : rules // ignore: cast_nullable_to_non_nullable
              as FundRules,
      financials: null == financials
          ? _value.financials
          : financials // ignore: cast_nullable_to_non_nullable
              as FundFinancials,
      manifest: freezed == manifest
          ? _value.manifest
          : manifest // ignore: cast_nullable_to_non_nullable
              as FundManifest?,
    ));
  }
}

/// @nodoc

class _$FundImpl implements _Fund {
  const _$FundImpl(
      {required this.fundId,
      required this.details,
      required this.config,
      required this.rules,
      required this.financials,
      this.manifest});

  @override
  final String fundId;
  @override
  final FundDetails details;
  @override
  final FundConfig config;
  @override
  final FundRules rules;
  @override
  final FundFinancials financials;
  @override
  final FundManifest? manifest;

  @override
  String toString() {
    return 'Fund(fundId: $fundId, details: $details, config: $config, rules: $rules, financials: $financials, manifest: $manifest)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FundImpl &&
            (identical(other.fundId, fundId) || other.fundId == fundId) &&
            (identical(other.details, details) || other.details == details) &&
            (identical(other.config, config) || other.config == config) &&
            (identical(other.rules, rules) || other.rules == rules) &&
            (identical(other.financials, financials) ||
                other.financials == financials) &&
            (identical(other.manifest, manifest) ||
                other.manifest == manifest));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType, fundId, details, config, rules, financials, manifest);

  /// Create a copy of Fund
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$FundImplCopyWith<_$FundImpl> get copyWith =>
      __$$FundImplCopyWithImpl<_$FundImpl>(this, _$identity);
}

abstract class _Fund implements Fund {
  const factory _Fund(
      {required final String fundId,
      required final FundDetails details,
      required final FundConfig config,
      required final FundRules rules,
      required final FundFinancials financials,
      final FundManifest? manifest}) = _$FundImpl;

  @override
  String get fundId;
  @override
  FundDetails get details;
  @override
  FundConfig get config;
  @override
  FundRules get rules;
  @override
  FundFinancials get financials;
  @override
  FundManifest? get manifest;

  /// Create a copy of Fund
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$FundImplCopyWith<_$FundImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
