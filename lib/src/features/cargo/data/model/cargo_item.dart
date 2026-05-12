import 'package:equatable/equatable.dart';

class CargoStage extends Equatable {
  const CargoStage({
    this.isCompleted = false,
    this.hasException = false,
    this.updatedAt,
    this.note,
    this.trackingCode,
    this.calculatedWeight,
    this.processingNote,
    this.manifestCode,
    this.customsBalance,
    this.logisticsNote,
    this.rating,
    this.feedback,
  });

  final bool isCompleted;
  final bool hasException;
  final DateTime? updatedAt;
  final String? note;
  final String? trackingCode;
  final double? calculatedWeight;
  final String? processingNote;
  final String? manifestCode;
  final double? customsBalance;
  final String? logisticsNote;
  final double? rating;
  final String? feedback;

  @override
  List<Object?> get props => [isCompleted, hasException, updatedAt, trackingCode];
}

class CargoItem extends Equatable {
  const CargoItem({
    required this.id,
    required this.trackCode,
    required this.clientName,
    this.clientTier = 'Regular Client',
    required this.clientAddress,
    required this.clientPhone,
    required this.totalWeight,
    this.tillWarehouse,
    this.inChina,
    this.onFlight,
    this.inUzb,
    this.tillClient,
    this.received,
  });

  final int id;
  final String trackCode;
  final String clientName;
  final String clientTier;
  final String clientAddress;
  final String clientPhone;
  final double totalWeight;
  final CargoStage? tillWarehouse;
  final CargoStage? inChina;
  final CargoStage? onFlight;
  final CargoStage? inUzb;
  final CargoStage? tillClient;
  final CargoStage? received;

  @override
  List<Object?> get props => [id];
}
