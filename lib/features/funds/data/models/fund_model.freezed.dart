// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'fund_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

FundConfig _$FundConfigFromJson(Map<String, dynamic> json) {
  return _FundConfig.fromJson(json);
}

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

  /// Serializes this FundConfig to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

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
@JsonSerializable()
class _$FundConfigImpl implements _FundConfig {
  const _$FundConfigImpl(
      {this.canLend = false,
      this.hasMandatoryFee = false,
      this.allowDonations = true,
      this.requiresGuarantor = false,
      this.distributesProfits = false,
      this.loanEligibilityMonths});

  factory _$FundConfigImpl.fromJson(Map<String, dynamic> json) =>
      _$$FundConfigImplFromJson(json);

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

  @JsonKey(includeFromJson: false, includeToJson: false)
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

  @override
  Map<String, dynamic> toJson() {
    return _$$FundConfigImplToJson(
      this,
    );
  }
}

abstract class _FundConfig implements FundConfig {
  const factory _FundConfig(
      {final bool canLend,
      final bool hasMandatoryFee,
      final bool allowDonations,
      final bool requiresGuarantor,
      final bool distributesProfits,
      final int? loanEligibilityMonths}) = _$FundConfigImpl;

  factory _FundConfig.fromJson(Map<String, dynamic> json) =
      _$FundConfigImpl.fromJson;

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

FundManifest _$FundManifestFromJson(Map<String, dynamic> json) {
  return _FundManifest.fromJson(json);
}

/// @nodoc
mixin _$FundManifest {
  /// The reason why this fund was created
  String get creationReason => throw _privateConstructorUsedError;

  /// List of goals this fund aims to achieve
  List<String> get goals => throw _privateConstructorUsedError;

  /// List of resolutions or decisions made about this fund
  List<String> get resolutions => throw _privateConstructorUsedError;

  /// Serializes this FundManifest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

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
@JsonSerializable()
class _$FundManifestImpl implements _FundManifest {
  const _$FundManifestImpl(
      {required this.creationReason,
      final List<String> goals = const [],
      final List<String> resolutions = const []})
      : _goals = goals,
        _resolutions = resolutions;

  factory _$FundManifestImpl.fromJson(Map<String, dynamic> json) =>
      _$$FundManifestImplFromJson(json);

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

  @JsonKey(includeFromJson: false, includeToJson: false)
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

  @override
  Map<String, dynamic> toJson() {
    return _$$FundManifestImplToJson(
      this,
    );
  }
}

abstract class _FundManifest implements FundManifest {
  const factory _FundManifest(
      {required final String creationReason,
      final List<String> goals,
      final List<String> resolutions}) = _$FundManifestImpl;

  factory _FundManifest.fromJson(Map<String, dynamic> json) =
      _$FundManifestImpl.fromJson;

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

FundDetailsModel _$FundDetailsModelFromJson(Map<String, dynamic> json) {
  return _FundDetailsModel.fromJson(json);
}

/// @nodoc
mixin _$FundDetailsModel {
  MultilingualNameModel get name => throw _privateConstructorUsedError;
  String get description => throw _privateConstructorUsedError;
  String get icon => throw _privateConstructorUsedError;

  /// Serializes this FundDetailsModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of FundDetailsModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $FundDetailsModelCopyWith<FundDetailsModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $FundDetailsModelCopyWith<$Res> {
  factory $FundDetailsModelCopyWith(
          FundDetailsModel value, $Res Function(FundDetailsModel) then) =
      _$FundDetailsModelCopyWithImpl<$Res, FundDetailsModel>;
  @useResult
  $Res call({MultilingualNameModel name, String description, String icon});

  $MultilingualNameModelCopyWith<$Res> get name;
}

/// @nodoc
class _$FundDetailsModelCopyWithImpl<$Res, $Val extends FundDetailsModel>
    implements $FundDetailsModelCopyWith<$Res> {
  _$FundDetailsModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of FundDetailsModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? description = null,
    Object? icon = null,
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
      icon: null == icon
          ? _value.icon
          : icon // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }

  /// Create a copy of FundDetailsModel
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
abstract class _$$FundDetailsModelImplCopyWith<$Res>
    implements $FundDetailsModelCopyWith<$Res> {
  factory _$$FundDetailsModelImplCopyWith(_$FundDetailsModelImpl value,
          $Res Function(_$FundDetailsModelImpl) then) =
      __$$FundDetailsModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({MultilingualNameModel name, String description, String icon});

  @override
  $MultilingualNameModelCopyWith<$Res> get name;
}

/// @nodoc
class __$$FundDetailsModelImplCopyWithImpl<$Res>
    extends _$FundDetailsModelCopyWithImpl<$Res, _$FundDetailsModelImpl>
    implements _$$FundDetailsModelImplCopyWith<$Res> {
  __$$FundDetailsModelImplCopyWithImpl(_$FundDetailsModelImpl _value,
      $Res Function(_$FundDetailsModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of FundDetailsModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? description = null,
    Object? icon = null,
  }) {
    return _then(_$FundDetailsModelImpl(
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as MultilingualNameModel,
      description: null == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      icon: null == icon
          ? _value.icon
          : icon // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$FundDetailsModelImpl implements _FundDetailsModel {
  const _$FundDetailsModelImpl(
      {required this.name, required this.description, this.icon = '💰'});

  factory _$FundDetailsModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$FundDetailsModelImplFromJson(json);

  @override
  final MultilingualNameModel name;
  @override
  final String description;
  @override
  @JsonKey()
  final String icon;

  @override
  String toString() {
    return 'FundDetailsModel(name: $name, description: $description, icon: $icon)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FundDetailsModelImpl &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.icon, icon) || other.icon == icon));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, name, description, icon);

  /// Create a copy of FundDetailsModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$FundDetailsModelImplCopyWith<_$FundDetailsModelImpl> get copyWith =>
      __$$FundDetailsModelImplCopyWithImpl<_$FundDetailsModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$FundDetailsModelImplToJson(
      this,
    );
  }
}

abstract class _FundDetailsModel implements FundDetailsModel {
  const factory _FundDetailsModel(
      {required final MultilingualNameModel name,
      required final String description,
      final String icon}) = _$FundDetailsModelImpl;

  factory _FundDetailsModel.fromJson(Map<String, dynamic> json) =
      _$FundDetailsModelImpl.fromJson;

  @override
  MultilingualNameModel get name;
  @override
  String get description;
  @override
  String get icon;

  /// Create a copy of FundDetailsModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$FundDetailsModelImplCopyWith<_$FundDetailsModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

FundRulesModel _$FundRulesModelFromJson(Map<String, dynamic> json) {
  return _FundRulesModel.fromJson(json);
}

/// @nodoc
mixin _$FundRulesModel {
  double get monthlyFee => throw _privateConstructorUsedError;
  int get penaltyMonthsLimit => throw _privateConstructorUsedError;

  /// Serializes this FundRulesModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of FundRulesModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $FundRulesModelCopyWith<FundRulesModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $FundRulesModelCopyWith<$Res> {
  factory $FundRulesModelCopyWith(
          FundRulesModel value, $Res Function(FundRulesModel) then) =
      _$FundRulesModelCopyWithImpl<$Res, FundRulesModel>;
  @useResult
  $Res call({double monthlyFee, int penaltyMonthsLimit});
}

/// @nodoc
class _$FundRulesModelCopyWithImpl<$Res, $Val extends FundRulesModel>
    implements $FundRulesModelCopyWith<$Res> {
  _$FundRulesModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of FundRulesModel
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
abstract class _$$FundRulesModelImplCopyWith<$Res>
    implements $FundRulesModelCopyWith<$Res> {
  factory _$$FundRulesModelImplCopyWith(_$FundRulesModelImpl value,
          $Res Function(_$FundRulesModelImpl) then) =
      __$$FundRulesModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({double monthlyFee, int penaltyMonthsLimit});
}

/// @nodoc
class __$$FundRulesModelImplCopyWithImpl<$Res>
    extends _$FundRulesModelCopyWithImpl<$Res, _$FundRulesModelImpl>
    implements _$$FundRulesModelImplCopyWith<$Res> {
  __$$FundRulesModelImplCopyWithImpl(
      _$FundRulesModelImpl _value, $Res Function(_$FundRulesModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of FundRulesModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? monthlyFee = null,
    Object? penaltyMonthsLimit = null,
  }) {
    return _then(_$FundRulesModelImpl(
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
@JsonSerializable()
class _$FundRulesModelImpl implements _FundRulesModel {
  const _$FundRulesModelImpl(
      {required this.monthlyFee, this.penaltyMonthsLimit = 3});

  factory _$FundRulesModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$FundRulesModelImplFromJson(json);

  @override
  final double monthlyFee;
  @override
  @JsonKey()
  final int penaltyMonthsLimit;

  @override
  String toString() {
    return 'FundRulesModel(monthlyFee: $monthlyFee, penaltyMonthsLimit: $penaltyMonthsLimit)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FundRulesModelImpl &&
            (identical(other.monthlyFee, monthlyFee) ||
                other.monthlyFee == monthlyFee) &&
            (identical(other.penaltyMonthsLimit, penaltyMonthsLimit) ||
                other.penaltyMonthsLimit == penaltyMonthsLimit));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, monthlyFee, penaltyMonthsLimit);

  /// Create a copy of FundRulesModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$FundRulesModelImplCopyWith<_$FundRulesModelImpl> get copyWith =>
      __$$FundRulesModelImplCopyWithImpl<_$FundRulesModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$FundRulesModelImplToJson(
      this,
    );
  }
}

abstract class _FundRulesModel implements FundRulesModel {
  const factory _FundRulesModel(
      {required final double monthlyFee,
      final int penaltyMonthsLimit}) = _$FundRulesModelImpl;

  factory _FundRulesModel.fromJson(Map<String, dynamic> json) =
      _$FundRulesModelImpl.fromJson;

  @override
  double get monthlyFee;
  @override
  int get penaltyMonthsLimit;

  /// Create a copy of FundRulesModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$FundRulesModelImplCopyWith<_$FundRulesModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

FundFinancialsModel _$FundFinancialsModelFromJson(Map<String, dynamic> json) {
  return _FundFinancialsModel.fromJson(json);
}

/// @nodoc
mixin _$FundFinancialsModel {
  double get totalBalance => throw _privateConstructorUsedError;
  double get totalDebt => throw _privateConstructorUsedError;
  double? get goalAmount => throw _privateConstructorUsedError;

  /// Serializes this FundFinancialsModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of FundFinancialsModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $FundFinancialsModelCopyWith<FundFinancialsModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $FundFinancialsModelCopyWith<$Res> {
  factory $FundFinancialsModelCopyWith(
          FundFinancialsModel value, $Res Function(FundFinancialsModel) then) =
      _$FundFinancialsModelCopyWithImpl<$Res, FundFinancialsModel>;
  @useResult
  $Res call({double totalBalance, double totalDebt, double? goalAmount});
}

/// @nodoc
class _$FundFinancialsModelCopyWithImpl<$Res, $Val extends FundFinancialsModel>
    implements $FundFinancialsModelCopyWith<$Res> {
  _$FundFinancialsModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of FundFinancialsModel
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
abstract class _$$FundFinancialsModelImplCopyWith<$Res>
    implements $FundFinancialsModelCopyWith<$Res> {
  factory _$$FundFinancialsModelImplCopyWith(_$FundFinancialsModelImpl value,
          $Res Function(_$FundFinancialsModelImpl) then) =
      __$$FundFinancialsModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({double totalBalance, double totalDebt, double? goalAmount});
}

/// @nodoc
class __$$FundFinancialsModelImplCopyWithImpl<$Res>
    extends _$FundFinancialsModelCopyWithImpl<$Res, _$FundFinancialsModelImpl>
    implements _$$FundFinancialsModelImplCopyWith<$Res> {
  __$$FundFinancialsModelImplCopyWithImpl(_$FundFinancialsModelImpl _value,
      $Res Function(_$FundFinancialsModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of FundFinancialsModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? totalBalance = null,
    Object? totalDebt = null,
    Object? goalAmount = freezed,
  }) {
    return _then(_$FundFinancialsModelImpl(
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
@JsonSerializable()
class _$FundFinancialsModelImpl implements _FundFinancialsModel {
  const _$FundFinancialsModelImpl(
      {this.totalBalance = 0.0, this.totalDebt = 0.0, this.goalAmount});

  factory _$FundFinancialsModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$FundFinancialsModelImplFromJson(json);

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
    return 'FundFinancialsModel(totalBalance: $totalBalance, totalDebt: $totalDebt, goalAmount: $goalAmount)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FundFinancialsModelImpl &&
            (identical(other.totalBalance, totalBalance) ||
                other.totalBalance == totalBalance) &&
            (identical(other.totalDebt, totalDebt) ||
                other.totalDebt == totalDebt) &&
            (identical(other.goalAmount, goalAmount) ||
                other.goalAmount == goalAmount));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, totalBalance, totalDebt, goalAmount);

  /// Create a copy of FundFinancialsModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$FundFinancialsModelImplCopyWith<_$FundFinancialsModelImpl> get copyWith =>
      __$$FundFinancialsModelImplCopyWithImpl<_$FundFinancialsModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$FundFinancialsModelImplToJson(
      this,
    );
  }
}

abstract class _FundFinancialsModel implements FundFinancialsModel {
  const factory _FundFinancialsModel(
      {final double totalBalance,
      final double totalDebt,
      final double? goalAmount}) = _$FundFinancialsModelImpl;

  factory _FundFinancialsModel.fromJson(Map<String, dynamic> json) =
      _$FundFinancialsModelImpl.fromJson;

  @override
  double get totalBalance;
  @override
  double get totalDebt;
  @override
  double? get goalAmount;

  /// Create a copy of FundFinancialsModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$FundFinancialsModelImplCopyWith<_$FundFinancialsModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

FundModel _$FundModelFromJson(Map<String, dynamic> json) {
  return _FundModel.fromJson(json);
}

/// @nodoc
mixin _$FundModel {
  String get fundId => throw _privateConstructorUsedError;
  FundDetailsModel get details => throw _privateConstructorUsedError;
  FundConfig get config => throw _privateConstructorUsedError;
  FundRulesModel get rules => throw _privateConstructorUsedError;
  FundFinancialsModel get financials => throw _privateConstructorUsedError;
  FundManifest? get manifest => throw _privateConstructorUsedError;

  /// Serializes this FundModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of FundModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $FundModelCopyWith<FundModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $FundModelCopyWith<$Res> {
  factory $FundModelCopyWith(FundModel value, $Res Function(FundModel) then) =
      _$FundModelCopyWithImpl<$Res, FundModel>;
  @useResult
  $Res call(
      {String fundId,
      FundDetailsModel details,
      FundConfig config,
      FundRulesModel rules,
      FundFinancialsModel financials,
      FundManifest? manifest});

  $FundDetailsModelCopyWith<$Res> get details;
  $FundConfigCopyWith<$Res> get config;
  $FundRulesModelCopyWith<$Res> get rules;
  $FundFinancialsModelCopyWith<$Res> get financials;
  $FundManifestCopyWith<$Res>? get manifest;
}

/// @nodoc
class _$FundModelCopyWithImpl<$Res, $Val extends FundModel>
    implements $FundModelCopyWith<$Res> {
  _$FundModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of FundModel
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
              as FundDetailsModel,
      config: null == config
          ? _value.config
          : config // ignore: cast_nullable_to_non_nullable
              as FundConfig,
      rules: null == rules
          ? _value.rules
          : rules // ignore: cast_nullable_to_non_nullable
              as FundRulesModel,
      financials: null == financials
          ? _value.financials
          : financials // ignore: cast_nullable_to_non_nullable
              as FundFinancialsModel,
      manifest: freezed == manifest
          ? _value.manifest
          : manifest // ignore: cast_nullable_to_non_nullable
              as FundManifest?,
    ) as $Val);
  }

  /// Create a copy of FundModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $FundDetailsModelCopyWith<$Res> get details {
    return $FundDetailsModelCopyWith<$Res>(_value.details, (value) {
      return _then(_value.copyWith(details: value) as $Val);
    });
  }

  /// Create a copy of FundModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $FundConfigCopyWith<$Res> get config {
    return $FundConfigCopyWith<$Res>(_value.config, (value) {
      return _then(_value.copyWith(config: value) as $Val);
    });
  }

  /// Create a copy of FundModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $FundRulesModelCopyWith<$Res> get rules {
    return $FundRulesModelCopyWith<$Res>(_value.rules, (value) {
      return _then(_value.copyWith(rules: value) as $Val);
    });
  }

  /// Create a copy of FundModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $FundFinancialsModelCopyWith<$Res> get financials {
    return $FundFinancialsModelCopyWith<$Res>(_value.financials, (value) {
      return _then(_value.copyWith(financials: value) as $Val);
    });
  }

  /// Create a copy of FundModel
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
abstract class _$$FundModelImplCopyWith<$Res>
    implements $FundModelCopyWith<$Res> {
  factory _$$FundModelImplCopyWith(
          _$FundModelImpl value, $Res Function(_$FundModelImpl) then) =
      __$$FundModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String fundId,
      FundDetailsModel details,
      FundConfig config,
      FundRulesModel rules,
      FundFinancialsModel financials,
      FundManifest? manifest});

  @override
  $FundDetailsModelCopyWith<$Res> get details;
  @override
  $FundConfigCopyWith<$Res> get config;
  @override
  $FundRulesModelCopyWith<$Res> get rules;
  @override
  $FundFinancialsModelCopyWith<$Res> get financials;
  @override
  $FundManifestCopyWith<$Res>? get manifest;
}

/// @nodoc
class __$$FundModelImplCopyWithImpl<$Res>
    extends _$FundModelCopyWithImpl<$Res, _$FundModelImpl>
    implements _$$FundModelImplCopyWith<$Res> {
  __$$FundModelImplCopyWithImpl(
      _$FundModelImpl _value, $Res Function(_$FundModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of FundModel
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
    return _then(_$FundModelImpl(
      fundId: null == fundId
          ? _value.fundId
          : fundId // ignore: cast_nullable_to_non_nullable
              as String,
      details: null == details
          ? _value.details
          : details // ignore: cast_nullable_to_non_nullable
              as FundDetailsModel,
      config: null == config
          ? _value.config
          : config // ignore: cast_nullable_to_non_nullable
              as FundConfig,
      rules: null == rules
          ? _value.rules
          : rules // ignore: cast_nullable_to_non_nullable
              as FundRulesModel,
      financials: null == financials
          ? _value.financials
          : financials // ignore: cast_nullable_to_non_nullable
              as FundFinancialsModel,
      manifest: freezed == manifest
          ? _value.manifest
          : manifest // ignore: cast_nullable_to_non_nullable
              as FundManifest?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$FundModelImpl implements _FundModel {
  const _$FundModelImpl(
      {required this.fundId,
      required this.details,
      required this.config,
      required this.rules,
      required this.financials,
      this.manifest});

  factory _$FundModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$FundModelImplFromJson(json);

  @override
  final String fundId;
  @override
  final FundDetailsModel details;
  @override
  final FundConfig config;
  @override
  final FundRulesModel rules;
  @override
  final FundFinancialsModel financials;
  @override
  final FundManifest? manifest;

  @override
  String toString() {
    return 'FundModel(fundId: $fundId, details: $details, config: $config, rules: $rules, financials: $financials, manifest: $manifest)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FundModelImpl &&
            (identical(other.fundId, fundId) || other.fundId == fundId) &&
            (identical(other.details, details) || other.details == details) &&
            (identical(other.config, config) || other.config == config) &&
            (identical(other.rules, rules) || other.rules == rules) &&
            (identical(other.financials, financials) ||
                other.financials == financials) &&
            (identical(other.manifest, manifest) ||
                other.manifest == manifest));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType, fundId, details, config, rules, financials, manifest);

  /// Create a copy of FundModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$FundModelImplCopyWith<_$FundModelImpl> get copyWith =>
      __$$FundModelImplCopyWithImpl<_$FundModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$FundModelImplToJson(
      this,
    );
  }
}

abstract class _FundModel implements FundModel {
  const factory _FundModel(
      {required final String fundId,
      required final FundDetailsModel details,
      required final FundConfig config,
      required final FundRulesModel rules,
      required final FundFinancialsModel financials,
      final FundManifest? manifest}) = _$FundModelImpl;

  factory _FundModel.fromJson(Map<String, dynamic> json) =
      _$FundModelImpl.fromJson;

  @override
  String get fundId;
  @override
  FundDetailsModel get details;
  @override
  FundConfig get config;
  @override
  FundRulesModel get rules;
  @override
  FundFinancialsModel get financials;
  @override
  FundManifest? get manifest;

  /// Create a copy of FundModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$FundModelImplCopyWith<_$FundModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
