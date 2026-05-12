import 'package:air_cargo_front/core/data/data_state.dart';
import 'package:air_cargo_front/core/data/no_params.dart';
import 'package:air_cargo_front/src/features/flight/data/model/flight_item.dart';
import 'package:air_cargo_front/src/features/flight/domain/usecase/get_flights_usecase.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

part 'flight_state.dart';

class FlightCubit extends Cubit<FlightState> {
  FlightCubit(this._getFlights) : super(const FlightState());

  final GetFlightsUsecase _getFlights;

  Future<void> loadFlights() async {
    emit(state.copyWith(status: FlightLoadStatus.loading));
    final result = await _getFlights(NoParams());
    if (result is DataSuccess<List<FlightItem>>) {
      emit(state.copyWith(status: FlightLoadStatus.success, flights: result.data));
    } else {
      emit(state.copyWith(status: FlightLoadStatus.error, message: result.errorMsg));
    }
  }

  void selectTab(FlightTab tab) => emit(state.copyWith(selectedTab: tab));

  void selectFlight(FlightItem? flight) =>
      emit(state.copyWith(selectedFlight: flight, clearSelected: flight == null));
}
