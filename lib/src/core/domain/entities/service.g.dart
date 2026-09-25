// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'service.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Service _$ServiceFromJson(Map<String, dynamic> json) => _Service(
  id: (json['id'] as num?)?.toInt(),
  name: json['name'] as String,
  duration: Duration(microseconds: (json['duration'] as num).toInt()),
  deletedAt: json['deletedAt'] == null
      ? null
      : DateTime.parse(json['deletedAt'] as String),
);

Map<String, dynamic> _$ServiceToJson(_Service instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'duration': instance.duration.inMicroseconds,
  'deletedAt': instance.deletedAt?.toIso8601String(),
};
