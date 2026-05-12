import 'package:air_cargo_front/core/data/data_state.dart';
import 'package:air_cargo_front/core/data/no_params.dart';
import 'package:air_cargo_front/core/data/usecase_base.dart';
import 'package:air_cargo_front/src/features/destinations/data/model/destination_model.dart';
import 'package:air_cargo_front/src/features/destinations/domain/repo/destination_repo.dart';

class GetDestinationsUsecase extends UseCaseBase<List<DestinationModel>, NoParams> {
  GetDestinationsUsecase(this._repo);
  final DestinationRepo _repo;

  @override
  Future<DataState<List<DestinationModel>>> call(NoParams params) =>
      _repo.getDestinations();
}
