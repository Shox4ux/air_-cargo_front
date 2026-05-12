import 'package:air_cargo_front/core/data/data_state.dart';
import 'package:air_cargo_front/src/features/client/data/model/client_response.dart';

abstract class ClientRepo {
  Future<DataState<List<ClientResponse>>> getClients();
}
