import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';
part 'cargo_response.g.dart';

@JsonSerializable()
class CargoResponse extends Equatable {
  final int id;
  final String trackCode;
  final String fromDestination;
  final String toDestination;
  final int clientId;
  final int flightId;

  const CargoResponse({
    required this.id,
    required this.trackCode,
    required this.fromDestination,
    required this.toDestination,
    required this.clientId,
    required this.flightId,
  });

  @override
  List<Object?> get props => [id];
}
