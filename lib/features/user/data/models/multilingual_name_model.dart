import 'package:freezed_annotation/freezed_annotation.dart';

part 'multilingual_name_model.freezed.dart';
part 'multilingual_name_model.g.dart';

/// Multilingual name model for Arabic and English
@freezed
class MultilingualNameModel with _$MultilingualNameModel {
  const factory MultilingualNameModel({
    required String ar,
    required String en,
  }) = _MultilingualNameModel;

  factory MultilingualNameModel.fromJson(Map<String, dynamic> json) =>
      _$MultilingualNameModelFromJson(json);
}
