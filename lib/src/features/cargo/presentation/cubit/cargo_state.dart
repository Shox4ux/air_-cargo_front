part of 'cargo_cubit.dart';

enum CargoLoadStatus { initial, loading, success, error }

class CargoState extends Equatable {
  const CargoState({
    this.status = CargoLoadStatus.initial,
    this.cargos = const [],
    this.message,
    this.expandedId,
  });

  final CargoLoadStatus status;
  final List<CargoItem> cargos;
  final String? message;
  final int? expandedId;

  @override
  List<Object?> get props => [status, cargos, message, expandedId];

  CargoState copyWith({
    CargoLoadStatus? status,
    List<CargoItem>? cargos,
    String? message,
    int? expandedId,
    bool clearExpanded = false,
  }) {
    return CargoState(
      status: status ?? this.status,
      cargos: cargos ?? this.cargos,
      message: message ?? this.message,
      expandedId: clearExpanded ? null : (expandedId ?? this.expandedId),
    );
  }
}
