import 'package:air_cargo_front/core/data/data_state.dart';
import 'package:air_cargo_front/core/data/no_params.dart';
import 'package:air_cargo_front/core/data/usecase_base.dart';
import 'package:air_cargo_front/src/features/client/data/model/client_response.dart';
import 'package:air_cargo_front/src/features/client/domain/repo/client_repo.dart';

class GetClientsUsecase implements UseCaseBase<List<ClientResponse>, NoParams> {
  final ClientRepo _repo;
  GetClientsUsecase(this._repo);

  @override
  Future<DataState<List<ClientResponse>>> call(NoParams params) {
    return _repo.getClients();
  }
}
