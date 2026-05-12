import 'package:air_cargo_front/core/data/data_state.dart';
import 'package:air_cargo_front/core/data/no_params.dart';
import 'package:air_cargo_front/src/features/cargo/data/model/cargo_item.dart';
import 'package:air_cargo_front/src/features/cargo/domain/repo/cargo_repo.dart';
import 'package:air_cargo_front/src/features/cargo/utils/fake_cargos.dart';

class CargoRepoImpl implements CargoRepo {
  @override
  Future<DataState<List<CargoItem>>> getCargos(NoParams params) async {
    await Future.delayed(const Duration(milliseconds: 400));
    return DataSuccess(fakeCargos);
  }
}
