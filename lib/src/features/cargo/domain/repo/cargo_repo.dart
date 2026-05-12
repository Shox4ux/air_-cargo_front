import 'package:air_cargo_front/core/data/data_state.dart';
import 'package:air_cargo_front/core/data/no_params.dart';
import 'package:air_cargo_front/src/features/cargo/data/model/cargo_item.dart';

abstract class CargoRepo {
  Future<DataState<List<CargoItem>>> getCargos(NoParams params);
}
