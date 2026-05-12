import 'package:air_cargo_front/core/data/data_state.dart';
import 'package:air_cargo_front/core/data/no_params.dart';
import 'package:air_cargo_front/src/features/client/data/model/client_response.dart';
import 'package:air_cargo_front/src/features/client/domain/usecase/get_clients_usecase.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

part 'client_state.dart';

class ClientCubit extends Cubit<ClientState> {
  final GetClientsUsecase _getClients;
  ClientCubit(this._getClients) : super(ClientState());

  Future<void> getClients() async {
    emit(state.copyWith(status: ClientStStatus.loading));
    final res = await _getClients(NoParams());
    if (res is DataSuccess) {
      emit(state.copyWith(status: ClientStStatus.success, clients: res.data));
      return;
    } else {
      emit(state.copyWith(status: ClientStStatus.error, message: res.errorMsg));
    }
  }
}
