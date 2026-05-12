import 'package:equatable/equatable.dart';

enum WorkerStatus { onFlight, active, resting, onLeave }

class WorkerModel extends Equatable {
  const WorkerModel({
    required this.id,
    required this.name,
    required this.role,
    required this.status,
    required this.email,
    required this.phone,
    required this.location,
  });

  final int id;
  final String name;
  final String role;
  final WorkerStatus status;
  final String email;
  final String phone;
  final String location;

  @override
  List<Object?> get props => [id];
}
