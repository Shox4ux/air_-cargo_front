// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'flight_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

FlightResponse _$FlightResponseFromJson(Map<String, dynamic> json) =>
    FlightResponse(
      id: (json['id'] as num).toInt(),
      flightCode: json['flight_code'] as String,
      departureTime: DateTime.parse(json['departure_time'] as String),
      routeDestination: json['route_destination'] as String,
      workerId: (json['worker_id'] as num).toInt(),
      flightStatus: (json['flight_status'] as num).toInt(),
    );

Map<String, dynamic> _$FlightResponseToJson(FlightResponse instance) =>
    <String, dynamic>{
      'id': instance.id,
      'flight_code': instance.flightCode,
      'departure_time': instance.departureTime.toIso8601String(),
      'route_destination': instance.routeDestination,
      'worker_id': instance.workerId,
      'flight_status': instance.flightStatus,
    };
