import 'package:air_cargo_front/core/data/data_state.dart';
import 'package:air_cargo_front/src/features/destinations/data/model/destination_model.dart';

abstract class DestinationRepo {
  Future<DataState<List<DestinationModel>>> getDestinations();
}
