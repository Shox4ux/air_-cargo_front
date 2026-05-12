import 'package:equatable/equatable.dart';

enum LaneStatus { active, highDemand, maintenance }

class DestinationModel extends Equatable {
  const DestinationModel({
    required this.id,
    required this.fromCode,
    required this.fromName,
    required this.toCode,
    required this.toName,
    required this.activeFlights,
    required this.capacityPercent,
    required this.status,
    required this.managerName,
  });

  final int id;
  final String fromCode;
  final String fromName;
  final String toCode;
  final String toName;
  final int activeFlights;
  final double capacityPercent;
  final LaneStatus status;
  final String managerName;

  @override
  List<Object?> get props => [id];
}
