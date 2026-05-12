part of 'destination_cubit.dart';

enum DestinationStatus { initial, loading, success, error }

class DestinationState extends Equatable {
  const DestinationState({
    this.status = DestinationStatus.initial,
    this.destinations = const [],
    this.message,
  });

  final DestinationStatus status;
  final List<DestinationModel> destinations;
  final String? message;

  @override
  List<Object?> get props => [status, destinations, message];

  DestinationState copyWith({
    DestinationStatus? status,
    List<DestinationModel>? destinations,
    String? message,
  }) {
    return DestinationState(
      status: status ?? this.status,
      destinations: destinations ?? this.destinations,
      message: message ?? this.message,
    );
  }
}
