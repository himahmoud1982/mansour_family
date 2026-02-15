import 'package:freezed_annotation/freezed_annotation.dart';
import 'basic_info_model.dart';
import 'family_profile_model.dart';
import 'professional_profile_model.dart';
import 'medical_profile_model.dart';
import 'access_control_model.dart';
import 'system_meta_model.dart';
import 'multilingual_name_model.dart';

part 'user_model.freezed.dart';
part 'user_model.g.dart';

/// Comprehensive User Model
/// Contains all user profiles: basic, family, professional, medical, access control, and system metadata
@freezed
class UserModel with _$UserModel {
  const factory UserModel({
    required String uid,
    required BasicInfoModel basicInfo,
    required FamilyProfileModel familyProfile,
    required ProfessionalProfileModel professionalProfile,
    required MedicalProfileModel medicalProfile,
    required AccessControlModel accessControl,
    required SystemMetaModel systemMeta,
  }) = _UserModel;

  factory UserModel.fromJson(Map<String, dynamic> json) =>
      _$UserModelFromJson(json);

  /// Create a new user with default values
  factory UserModel.create({
    required String uid,
    required String phoneNumber,
    required String arabicName,
    required String englishName,
  }) {
    return UserModel(
      uid: uid,
      basicInfo: BasicInfoModel(
        fullName: MultilingualNameModel(ar: arabicName, en: englishName),
        phone: phoneNumber,
      ),
      familyProfile: const FamilyProfileModel(
        maritalStatus: MaritalStatus.single,
      ),
      professionalProfile: const ProfessionalProfileModel(),
      medicalProfile: const MedicalProfileModel(),
      accessControl: const AccessControlModel(
        role: UserRole.user,
      ),
      systemMeta: SystemMetaModel(
        qrCode: 'MANSOUR_$uid',
        createdAt: DateTime.now(),
      ),
    );
  }
}

/// Extension for UserModel to provide additional computed properties
extension UserModelX on UserModel {
  /// Get display name (returns English name by default)
  String get displayName => basicInfo.fullName.en;
}
