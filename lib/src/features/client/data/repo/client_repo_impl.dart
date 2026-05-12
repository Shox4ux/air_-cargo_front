import 'package:air_cargo_front/core/data/data_state.dart';
import 'package:air_cargo_front/src/features/client/data/model/client_response.dart';
import 'package:air_cargo_front/src/features/client/domain/repo/client_repo.dart';
import 'package:air_cargo_front/src/features/client/utils/fake_clients.dart';

class ClientRepoImpl implements ClientRepo {
  @override
  Future<DataState<List<ClientResponse>>> getClients() async {
    await Future.delayed(const Duration(milliseconds: 400));
    return DataSuccess(fakeClients);
  }
}
