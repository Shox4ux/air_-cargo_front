import 'package:air_cargo_front/core/data/data_state.dart';
import 'package:air_cargo_front/core/data/no_params.dart';
import 'package:air_cargo_front/src/features/flight/data/model/flight_item.dart';

abstract class FlightRepo {
  Future<DataState<List<FlightItem>>> getFlights(NoParams params);
}
