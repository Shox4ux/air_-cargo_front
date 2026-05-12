import 'package:air_cargo_front/core/data/data_state.dart';
import 'package:air_cargo_front/core/data/no_params.dart';
import 'package:air_cargo_front/src/features/cargo/data/model/cargo_item.dart';
import 'package:air_cargo_front/src/features/cargo/domain/usecase/get_cargos_usecase.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

part 'cargo_state.dart';

class CargoCubit extends Cubit<CargoState> {
  CargoCubit(this._getCargos) : super(const CargoState());

  final GetCargosUsecase _getCargos;

  Future<void> loadCargos() async {
    emit(state.copyWith(status: CargoLoadStatus.loading));
    final result = await _getCargos(NoParams());
    if (result is DataSuccess<List<CargoItem>>) {
      emit(state.copyWith(status: CargoLoadStatus.success, cargos: result.data));
    } else {
      emit(state.copyWith(status: CargoLoadStatus.error, message: result.errorMsg));
    }
  }

  void toggleExpanded(int id) {
    final next = state.expandedId == id ? null : id;
    emit(state.copyWith(expandedId: next, clearExpanded: next == null));
  }
}
