import 'package:air_cargo_front/core/data/data_state.dart';
import 'package:air_cargo_front/core/data/no_params.dart';
import 'package:air_cargo_front/src/features/flight/data/model/flight_item.dart';
import 'package:air_cargo_front/src/features/flight/domain/repo/flight_repo.dart';
import 'package:air_cargo_front/src/features/flight/utils/fake_flights.dart';

class FlightRepoImpl implements FlightRepo {
  @override
  Future<DataState<List<FlightItem>>> getFlights(NoParams params) async {
    await Future.delayed(const Duration(milliseconds: 400));
    return DataSuccess(fakeFlights);
  }
}
