// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cargo_status_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CargoStatusResponse _$CargoStatusResponseFromJson(Map<String, dynamic> json) =>
    CargoStatusResponse(
      id: (json['id'] as num).toInt(),
      cargoId: (json['cargo_id'] as num).toInt(),
      note: json['note'] as String,
      updatedAt: DateTime.parse(json['updated_at'] as String),
      updaterId: (json['updater_id'] as num).toInt(),
      statusType: (json['status_type'] as num).toInt(),
      statusState: (json['status_state'] as num).toInt(),
    );

Map<String, dynamic> _$CargoStatusResponseToJson(
  CargoStatusResponse instance,
) => <String, dynamic>{
  'id': instance.id,
  'cargo_id': instance.cargoId,
  'note': instance.note,
  'updated_at': instance.updatedAt.toIso8601String(),
  'updater_id': instance.updaterId,
  'status_type': instance.statusType,
  'status_state': instance.statusState,
};
