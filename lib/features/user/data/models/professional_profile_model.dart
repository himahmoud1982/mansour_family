import 'package:freezed_annotation/freezed_annotation.dart';

part 'professional_profile_model.freezed.dart';
part 'professional_profile_model.g.dart';

/// Professional profile model for competency directory (Yellow Pages)
@freezed
class ProfessionalProfileModel with _$ProfessionalProfileModel {
  const factory ProfessionalProfileModel({
    String? jobTitle,
    String? company,
    String? phoneWork,
    @Default(false) bool isPublic, // Visible in directory?
  }) = _ProfessionalProfileModel;

  factory ProfessionalProfileModel.fromJson(Map<String, dynamic> json) =>
      _$ProfessionalProfileModelFromJson(json);
}
