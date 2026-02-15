import 'package:freezed_annotation/freezed_annotation.dart';
import 'multilingual_name_model.dart';

part 'basic_info_model.freezed.dart';
part 'basic_info_model.g.dart';

/// Basic user information model
@freezed
class BasicInfoModel with _$BasicInfoModel {
  const factory BasicInfoModel({
    required MultilingualNameModel fullName,
    required String phone,
    String? email,
    String? address,
    String? avatarUrl,
  }) = _BasicInfoModel;

  factory BasicInfoModel.fromJson(Map<String, dynamic> json) =>
      _$BasicInfoModelFromJson(json);
}
