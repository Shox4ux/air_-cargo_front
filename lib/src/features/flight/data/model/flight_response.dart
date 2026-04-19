import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';
part 'flight_response.g.dart';

@JsonSerializable()
class FlightResponse extends Equatable {
  final int id;
  final String flightCode;
  final DateTime departureTime;
  final String routeDestination;
  final int workerId;
  final int flightStatus;

  const FlightResponse({
    required this.id,
    required this.flightCode,
    required this.departureTime,
    required this.routeDestination,
    required this.workerId,
    required this.flightStatus,
  });
  @override
  List<Object?> get props => [id];
}
