import 'package:air_cargo_front/core/data/data_state.dart';
import 'package:air_cargo_front/src/features/admin/data/model/worker_model.dart';

abstract class WorkerRepo {
  Future<DataState<List<WorkerModel>>> getWorkers();
}
