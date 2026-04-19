// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cargo_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CargoResponse _$CargoResponseFromJson(Map<String, dynamic> json) =>
    CargoResponse(
      id: (json['id'] as num).toInt(),
      trackCode: json['track_code'] as String,
      fromDestination: json['from_destination'] as String,
      toDestination: json['to_destination'] as String,
      clientId: (json['client_id'] as num).toInt(),
      flightId: (json['flight_id'] as num).toInt(),
    );

Map<String, dynamic> _$CargoResponseToJson(CargoResponse instance) =>
    <String, dynamic>{
      'id': instance.id,
      'track_code': instance.trackCode,
      'from_destination': instance.fromDestination,
      'to_destination': instance.toDestination,
      'client_id': instance.clientId,
      'flight_id': instance.flightId,
    };
