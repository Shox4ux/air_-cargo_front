import 'package:air_cargo_front/core/data/data_state.dart';
import 'package:air_cargo_front/core/data/no_params.dart';
import 'package:air_cargo_front/core/data/usecase_base.dart';
import 'package:air_cargo_front/src/features/flight/data/model/flight_item.dart';
import 'package:air_cargo_front/src/features/flight/domain/repo/flight_repo.dart';

class GetFlightsUsecase extends UseCaseBase<List<FlightItem>, NoParams> {
  GetFlightsUsecase(this._repo);
  final FlightRepo _repo;

  @override
  Future<DataState<List<FlightItem>>> call(NoParams params) =>
      _repo.getFlights(params);
}
