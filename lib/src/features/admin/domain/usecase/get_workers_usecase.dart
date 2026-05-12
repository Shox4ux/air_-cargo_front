import 'package:air_cargo_front/core/data/data_state.dart';
import 'package:air_cargo_front/core/data/no_params.dart';
import 'package:air_cargo_front/core/data/usecase_base.dart';
import 'package:air_cargo_front/src/features/admin/data/model/worker_model.dart';
import 'package:air_cargo_front/src/features/admin/domain/repo/worker_repo.dart';

class GetWorkersUsecase extends UseCaseBase<List<WorkerModel>, NoParams> {
  GetWorkersUsecase(this._repo);
  final WorkerRepo _repo;

  @override
  Future<DataState<List<WorkerModel>>> call(NoParams params) =>
      _repo.getWorkers();
}
