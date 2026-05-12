import 'package:equatable/equatable.dart';

enum FlightStatus { scheduled, delayed, inAir, arrived, boarding, completed, cancelled }

class ManifestItem extends Equatable {
  const ManifestItem({
    required this.trackingNumber,
    required this.weight,
    required this.price,
    this.isPaid = false,
    this.hasException = false,
  });

  final String trackingNumber;
  final double weight;
  final double price;
  final bool isPaid;
  final bool hasException;

  @override
  List<Object?> get props => [trackingNumber];
}

class FlightItem extends Equatable {
  const FlightItem({
    required this.id,
    required this.flightNumber,
    required this.date,
    required this.fromCode,
    required this.toCode,
    required this.workerName,
    this.workerRole = 'Lead Coordinator',
    required this.status,
    this.manifest = const [],
  });

  final int id;
  final String flightNumber;
  final DateTime date;
  final String fromCode;
  final String toCode;
  final String workerName;
  final String workerRole;
  final FlightStatus status;
  final List<ManifestItem> manifest;

  double get totalWeight =>
      manifest.fold(0, (sum, item) => sum + item.weight);

  double get totalAmount =>
      manifest.fold(0, (sum, item) => sum + item.price);

  double get paidAmount =>
      manifest.where((e) => e.isPaid).fold(0, (sum, item) => sum + item.price);

  double get unpaidAmount => totalAmount - paidAmount;

  @override
  List<Object?> get props => [id];
}
