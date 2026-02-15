import 'package:freezed_annotation/freezed_annotation.dart';
import 'dependent_model.dart';

part 'family_profile_model.freezed.dart';
part 'family_profile_model.g.dart';

/// Marital status enum
enum MaritalStatus {
  single,
  married,
  divorced,
  widowed,
}

/// Family profile model for genealogy
@freezed
class FamilyProfileModel with _$FamilyProfileModel {
  const factory FamilyProfileModel({
    String? parentId, // UID of father (null if root/founder)
    required MaritalStatus maritalStatus,
    String? wifeName, // Private field
    @Default([]) List<DependentModel> dependents,
  }) = _FamilyProfileModel;

  factory FamilyProfileModel.fromJson(Map<String, dynamic> json) =>
      _$FamilyProfileModelFromJson(json);
}
