// {T} is Type of return value , {P} is Type of params
import 'package:air_cargo_front/core/data/data_state.dart';

abstract class UseCaseBase<T, P> {
  Future<DataState<T>> call(P params);
}
