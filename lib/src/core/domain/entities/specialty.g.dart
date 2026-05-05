// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'specialty.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$SpecialtyImpl _$$SpecialtyImplFromJson(Map<String, dynamic> json) =>
    _$SpecialtyImpl(
      id: (json['id'] as num?)?.toInt(),
      name: json['name'] as String,
      deletedAt: json['deletedAt'] == null
          ? null
          : DateTime.parse(json['deletedAt'] as String),
    );

Map<String, dynamic> _$$SpecialtyImplToJson(_$SpecialtyImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'deletedAt': instance.deletedAt?.toIso8601String(),
    };
