import 'package:freezed_annotation/freezed_annotation.dart';

part 'medical_profile_model.freezed.dart';
part 'medical_profile_model.g.dart';

/// Blood type enum
enum BloodType {
  @JsonValue('A+')
  aPositive,
  @JsonValue('A-')
  aNegative,
  @JsonValue('B+')
  bPositive,
  @JsonValue('B-')
  bNegative,
  @JsonValue('AB+')
  abPositive,
  @JsonValue('AB-')
  abNegative,
  @JsonValue('O+')
  oPositive,
  @JsonValue('O-')
  oNegative,
}

/// Medical profile model for Family Blood Bank
@freezed
class MedicalProfileModel with _$MedicalProfileModel {
  const factory MedicalProfileModel({
    BloodType? bloodType,
    @Default(false) bool isDonor,
    String? emergencyContact,
    @Default(false) bool canDonatePlatelets,
  }) = _MedicalProfileModel;

  factory MedicalProfileModel.fromJson(Map<String, dynamic> json) =>
      _$MedicalProfileModelFromJson(json);
}
