part of 'flight_cubit.dart';

enum FlightLoadStatus { initial, loading, success, error }

enum FlightTab { active, completed, cancelled }

class FlightState extends Equatable {
  const FlightState({
    this.status = FlightLoadStatus.initial,
    this.flights = const [],
    this.message,
    this.selectedTab = FlightTab.active,
    this.selectedFlight,
  });

  final FlightLoadStatus status;
  final List<FlightItem> flights;
  final String? message;
  final FlightTab selectedTab;
  final FlightItem? selectedFlight;

  List<FlightItem> get filtered {
    switch (selectedTab) {
      case FlightTab.active:
        return flights
            .where((f) =>
                f.status == FlightStatus.scheduled ||
                f.status == FlightStatus.inAir ||
                f.status == FlightStatus.boarding ||
                f.status == FlightStatus.delayed)
            .toList();
      case FlightTab.completed:
        return flights
            .where((f) =>
                f.status == FlightStatus.arrived ||
                f.status == FlightStatus.completed)
            .toList();
      case FlightTab.cancelled:
        return flights
            .where((f) => f.status == FlightStatus.cancelled)
            .toList();
    }
  }

  @override
  List<Object?> get props => [status, flights, message, selectedTab, selectedFlight];

  FlightState copyWith({
    FlightLoadStatus? status,
    List<FlightItem>? flights,
    String? message,
    FlightTab? selectedTab,
    FlightItem? selectedFlight,
    bool clearSelected = false,
  }) {
    return FlightState(
      status: status ?? this.status,
      flights: flights ?? this.flights,
      message: message ?? this.message,
      selectedTab: selectedTab ?? this.selectedTab,
      selectedFlight: clearSelected ? null : (selectedFlight ?? this.selectedFlight),
    );
  }
}
