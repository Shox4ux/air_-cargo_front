import 'package:air_cargo_front/core/data/data_state.dart';
import 'package:air_cargo_front/core/data/no_params.dart';
import 'package:air_cargo_front/src/features/admin/data/model/worker_model.dart';
import 'package:air_cargo_front/src/features/admin/domain/usecase/get_workers_usecase.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

part 'worker_state.dart';

class WorkerCubit extends Cubit<WorkerState> {
  WorkerCubit(this._getWorkers) : super(const WorkerState());

  final GetWorkersUsecase _getWorkers;

  Future<void> loadWorkers() async {
    emit(state.copyWith(status: WorkerLoadStatus.loading));
    final result = await _getWorkers(NoParams());
    if (result is DataSuccess<List<WorkerModel>>) {
      emit(state.copyWith(status: WorkerLoadStatus.success, workers: result.data));
    } else {
      emit(state.copyWith(status: WorkerLoadStatus.error, message: result.errorMsg));
    }
  }
}
