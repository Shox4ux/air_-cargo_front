import 'package:air_cargo_front/core/data/data_state.dart';
import 'package:air_cargo_front/src/features/destinations/data/model/destination_model.dart';
import 'package:air_cargo_front/src/features/destinations/domain/repo/destination_repo.dart';
import 'package:air_cargo_front/src/features/destinations/utils/fake_destinations.dart';

class DestinationRepoImpl implements DestinationRepo {
  @override
  Future<DataState<List<DestinationModel>>> getDestinations() async {
    await Future.delayed(const Duration(milliseconds: 400));
    return const DataSuccess(fakeDestinations);
  }
}
