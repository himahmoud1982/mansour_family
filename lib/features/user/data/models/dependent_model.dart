import 'package:freezed_annotation/freezed_annotation.dart';

part 'dependent_model.freezed.dart';
part 'dependent_model.g.dart';

/// Dependent (child/family member) model
@freezed
class DependentModel with _$DependentModel {
  const factory DependentModel({
    required String name,
    required DateTime dob,
    required String gender,
    required String relation,
  }) = _DependentModel;

  factory DependentModel.fromJson(Map<String, dynamic> json) =>
      _$DependentModelFromJson(json);
}
