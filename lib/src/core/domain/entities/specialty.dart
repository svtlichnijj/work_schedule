import 'package:freezed_annotation/freezed_annotation.dart';

part 'specialty.freezed.dart';
part 'specialty.g.dart';

@freezed
sealed class Specialty with _$Specialty {
  const factory Specialty({
    int? id,
    required String name,
    @Default(null) DateTime? deletedAt,
  }) = _Specialty;

  const Specialty._();

  factory Specialty.fromJson(Map<String, dynamic> json) => _$SpecialtyFromJson(json);

  factory Specialty.empty() => const Specialty(name: '');

  bool get isEmpty => (id == null || id == 0 || id == -1) && name.isEmpty && deletedAt == null;

  bool get isDeleted => deletedAt != null;
}
