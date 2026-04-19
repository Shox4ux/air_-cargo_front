import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';

part 'cargo_status_response.g.dart';

@JsonSerializable()
class CargoStatusResponse extends Equatable {
  final int id;
  final int cargoId;
  final String note;
  final DateTime updatedAt;
  final int updaterId;
  final int statusType;
  final int statusState;

  const CargoStatusResponse({
    required this.id,
    required this.cargoId,
    required this.note,
    required this.updatedAt,
    required this.updaterId,
    required this.statusType,
    required this.statusState,
  });

  @override
  List<Object?> get props => [id];
}
