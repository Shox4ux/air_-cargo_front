import 'package:air_cargo_front/core/data/data_state.dart';
import 'package:air_cargo_front/core/data/no_params.dart';
import 'package:air_cargo_front/src/features/destinations/data/model/destination_model.dart';
import 'package:air_cargo_front/src/features/destinations/domain/usecase/get_destinations_usecase.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

part 'destination_state.dart';

class DestinationCubit extends Cubit<DestinationState> {
  DestinationCubit(this._getDestinations) : super(const DestinationState());

  final GetDestinationsUsecase _getDestinations;

  Future<void> loadDestinations() async {
    emit(state.copyWith(status: DestinationStatus.loading));
    final result = await _getDestinations(NoParams());
    if (result is DataSuccess<List<DestinationModel>>) {
      emit(state.copyWith(
        status: DestinationStatus.success,
        destinations: result.data,
      ));
    } else {
      emit(state.copyWith(
        status: DestinationStatus.error,
        message: result.errorMsg,
      ));
    }
  }
}
