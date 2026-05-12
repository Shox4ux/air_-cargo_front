import 'package:air_cargo_front/src/features/client/data/model/client_response.dart';
import 'package:air_cargo_front/src/utils/consts/app_urls.dart';
import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
part 'client_service.g.dart';

@RestApi(baseUrl: AppUrls.baseUrl)
abstract class ClientService {
  factory ClientService(Dio dio, {String baseUrl}) = _ClientService;

  @GET(AppUrls.clients)
  Future<HttpResponse<List<ClientResponse>>> getClients();
}
