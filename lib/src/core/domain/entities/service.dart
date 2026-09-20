import 'package:freezed_annotation/freezed_annotation.dart';

part 'service.freezed.dart';
part 'service.g.dart';

@freezed
sealed class Service with _$Service {
  const factory Service({
    int? id,
    required String name,
    required Duration duration,
    @Default(null) DateTime? deletedAt,
  }) = _Service;

  const Service._();

  factory Service.fromJson(Map<String, dynamic> json) => _$ServiceFromJson(json);

  bool get isNew => id == null || id! <= 0;

  bool get isDeleted => deletedAt != null;

  bool isEqualsServices(Service other) => this == other;
}
