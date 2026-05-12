import 'package:air_cargo_front/core/data/data_state.dart';
import 'package:air_cargo_front/src/features/admin/data/model/worker_model.dart';
import 'package:air_cargo_front/src/features/admin/domain/repo/worker_repo.dart';
import 'package:air_cargo_front/src/features/admin/utils/fake_workers.dart';

class WorkerRepoImpl implements WorkerRepo {
  @override
  Future<DataState<List<WorkerModel>>> getWorkers() async {
    await Future.delayed(const Duration(milliseconds: 400));
    return const DataSuccess(fakeWorkers);
  }
}
