import 'package:air_cargo_front/core/data/data_state.dart';
import 'package:air_cargo_front/core/data/no_params.dart';
import 'package:air_cargo_front/core/data/usecase_base.dart';
import 'package:air_cargo_front/src/features/cargo/data/model/cargo_item.dart';
import 'package:air_cargo_front/src/features/cargo/domain/repo/cargo_repo.dart';

class GetCargosUsecase extends UseCaseBase<List<CargoItem>, NoParams> {
  GetCargosUsecase(this._repo);
  final CargoRepo _repo;

  @override
  Future<DataState<List<CargoItem>>> call(NoParams params) =>
      _repo.getCargos(params);
}
