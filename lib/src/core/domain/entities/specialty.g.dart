// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'specialty.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Specialty _$SpecialtyFromJson(Map<String, dynamic> json) => _Specialty(
  id: (json['id'] as num?)?.toInt(),
  name: json['name'] as String,
  deletedAt: json['deletedAt'] == null
      ? null
      : DateTime.parse(json['deletedAt'] as String),
);

Map<String, dynamic> _$SpecialtyToJson(_Specialty instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'deletedAt': instance.deletedAt?.toIso8601String(),
    };
