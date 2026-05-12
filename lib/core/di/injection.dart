import 'package:air_cargo_front/src/features/admin/data/repo/worker_repo_impl.dart';
import 'package:air_cargo_front/src/features/admin/domain/repo/worker_repo.dart';
import 'package:air_cargo_front/src/features/admin/domain/usecase/get_workers_usecase.dart';
import 'package:air_cargo_front/src/features/admin/presentation/cubit/worker_cubit.dart';
import 'package:air_cargo_front/src/features/cargo/data/repo/cargo_repo_impl.dart';
import 'package:air_cargo_front/src/features/cargo/domain/repo/cargo_repo.dart';
import 'package:air_cargo_front/src/features/cargo/domain/usecase/get_cargos_usecase.dart';
import 'package:air_cargo_front/src/features/cargo/presentation/cubit/cargo_cubit.dart';
import 'package:air_cargo_front/src/features/client/data/repo/client_repo_impl.dart';
import 'package:air_cargo_front/src/features/client/domain/repo/client_repo.dart';
import 'package:air_cargo_front/src/features/client/domain/usecase/get_clients_usecase.dart';
import 'package:air_cargo_front/src/features/client/presentation/cubit/client_cubit.dart';
import 'package:air_cargo_front/src/features/destinations/data/repo/destination_repo_impl.dart';
import 'package:air_cargo_front/src/features/destinations/domain/repo/destination_repo.dart';
import 'package:air_cargo_front/src/features/destinations/domain/usecase/get_destinations_usecase.dart';
import 'package:air_cargo_front/src/features/destinations/presentation/cubit/destination_cubit.dart';
import 'package:air_cargo_front/src/features/flight/data/repo/flight_repo_impl.dart';
import 'package:air_cargo_front/src/features/flight/domain/repo/flight_repo.dart';
import 'package:air_cargo_front/src/features/flight/domain/usecase/get_flights_usecase.dart';
import 'package:air_cargo_front/src/features/flight/presentation/cubit/flight_cubit.dart';
import 'package:get_it/get_it.dart';

final sl = GetIt.instance;

void setupDi() {
  // ─── Cargo ───────────────────────────────────────────────────────────
  sl.registerLazySingleton<CargoRepo>(() => CargoRepoImpl());
  sl.registerLazySingleton(() => GetCargosUsecase(sl()));
  sl.registerFactory(() => CargoCubit(sl()));

  // ─── Flight ──────────────────────────────────────────────────────────
  sl.registerLazySingleton<FlightRepo>(() => FlightRepoImpl());
  sl.registerLazySingleton(() => GetFlightsUsecase(sl()));
  sl.registerFactory(() => FlightCubit(sl()));

  // ─── Client ──────────────────────────────────────────────────────────
  sl.registerLazySingleton<ClientRepo>(() => ClientRepoImpl());
  sl.registerLazySingleton(() => GetClientsUsecase(sl()));
  sl.registerFactory(() => ClientCubit(sl()));

  // ─── Destination ─────────────────────────────────────────────────────
  sl.registerLazySingleton<DestinationRepo>(() => DestinationRepoImpl());
  sl.registerLazySingleton(() => GetDestinationsUsecase(sl()));
  sl.registerFactory(() => DestinationCubit(sl()));

  // ─── Worker ──────────────────────────────────────────────────────────
  sl.registerLazySingleton<WorkerRepo>(() => WorkerRepoImpl());
  sl.registerLazySingleton(() => GetWorkersUsecase(sl()));
  sl.registerFactory(() => WorkerCubit(sl()));
}
