import 'package:air_cargo_front/core/data/data_state.dart';
import 'package:air_cargo_front/core/data/no_params.dart';
import 'package:air_cargo_front/src/features/admin/data/model/worker_model.dart';
import 'package:air_cargo_front/src/features/admin/domain/repo/worker_repo.dart';
import 'package:air_cargo_front/src/features/admin/domain/usecase/get_workers_usecase.dart';
import 'package:air_cargo_front/src/features/admin/presentation/cubit/worker_cubit.dart';
import 'package:air_cargo_front/src/features/cargo/data/model/cargo_item.dart';
import 'package:air_cargo_front/src/features/cargo/domain/repo/cargo_repo.dart';
import 'package:air_cargo_front/src/features/cargo/domain/usecase/get_cargos_usecase.dart';
import 'package:air_cargo_front/src/features/cargo/presentation/cubit/cargo_cubit.dart';
import 'package:air_cargo_front/src/features/client/data/model/client_response.dart';
import 'package:air_cargo_front/src/features/client/domain/repo/client_repo.dart';
import 'package:air_cargo_front/src/features/client/domain/usecase/get_clients_usecase.dart';
import 'package:air_cargo_front/src/features/client/presentation/cubit/client_cubit.dart';
import 'package:air_cargo_front/src/features/destinations/data/model/destination_model.dart';
import 'package:air_cargo_front/src/features/destinations/domain/repo/destination_repo.dart';
import 'package:air_cargo_front/src/features/destinations/domain/usecase/get_destinations_usecase.dart';
import 'package:air_cargo_front/src/features/destinations/presentation/cubit/destination_cubit.dart';
import 'package:air_cargo_front/src/features/flight/data/model/flight_item.dart';
import 'package:air_cargo_front/src/features/flight/domain/repo/flight_repo.dart';
import 'package:air_cargo_front/src/features/flight/domain/usecase/get_flights_usecase.dart';
import 'package:air_cargo_front/src/features/flight/presentation/cubit/flight_cubit.dart';
import 'package:air_cargo_front/src/home/presentation/bloc/drawer_cubit.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

// ─── Mocks ────────────────────────────────────────────────────────────────────

class MockCargoRepo extends Mock implements CargoRepo {}
class MockFlightRepo extends Mock implements FlightRepo {}
class MockClientRepo extends Mock implements ClientRepo {}
class MockDestinationRepo extends Mock implements DestinationRepo {}
class MockWorkerRepo extends Mock implements WorkerRepo {}

// ─── Fake stub data ───────────────────────────────────────────────────────────

const _cargo = CargoItem(
  id: 1,
  trackCode: 'ATR-001-CN',
  clientName: 'Test User',
  clientAddress: 'Tashkent',
  clientPhone: '+998901234567',
  totalWeight: 10.0,
);

final _flight = FlightItem(
  id: 1,
  flightNumber: 'GJ0001',
  date: DateTime(2024, 5, 12),
  fromCode: 'XIY',
  toCode: 'SKD',
  workerName: 'Test Worker',
  status: FlightStatus.scheduled,
);

const _client = ClientResponse(id: 1, telegramId: 123);

const _destination = DestinationModel(
  id: 1,
  fromCode: 'XIY',
  fromName: 'XIAN',
  toCode: 'SKD',
  toName: 'SAMARKAND',
  activeFlights: 5,
  capacityPercent: 70,
  status: LaneStatus.active,
  managerName: 'Test Manager',
);

const _worker = WorkerModel(
  id: 1,
  name: 'Test Worker',
  role: 'Pilot',
  status: WorkerStatus.active,
  email: 'test@test.com',
  phone: '+998901234567',
  location: 'TAS',
);

// ─── Tests ────────────────────────────────────────────────────────────────────

void main() {
  setUpAll(() {
    registerFallbackValue(NoParams());
  });

  // ─── CargoCubit ─────────────────────────────────────────────────────────────

  group('CargoCubit', () {
    late MockCargoRepo repo;

    setUp(() => repo = MockCargoRepo());

    test('initial state has correct defaults', () {
      final cubit = CargoCubit(GetCargosUsecase(repo));
      expect(cubit.state.status, CargoLoadStatus.initial);
      expect(cubit.state.cargos, isEmpty);
      expect(cubit.state.expandedId, isNull);
      cubit.close();
    });

    blocTest<CargoCubit, CargoState>(
      'loadCargos: emits loading → success',
      build: () {
        when(() => repo.getCargos(any()))
            .thenAnswer((_) async => const DataSuccess([_cargo]));
        return CargoCubit(GetCargosUsecase(repo));
      },
      act: (c) => c.loadCargos(),
      expect: () => [
        isA<CargoState>().having((s) => s.status, 'loading', CargoLoadStatus.loading),
        isA<CargoState>()
            .having((s) => s.status, 'success', CargoLoadStatus.success)
            .having((s) => s.cargos.length, 'count', 1),
      ],
    );

    blocTest<CargoCubit, CargoState>(
      'loadCargos: emits loading → error on failure',
      build: () {
        when(() => repo.getCargos(any()))
            .thenAnswer((_) async => const DataFailed('Network error'));
        return CargoCubit(GetCargosUsecase(repo));
      },
      act: (c) => c.loadCargos(),
      expect: () => [
        isA<CargoState>().having((s) => s.status, 'loading', CargoLoadStatus.loading),
        isA<CargoState>()
            .having((s) => s.status, 'error', CargoLoadStatus.error)
            .having((s) => s.message, 'msg', 'Network error'),
      ],
    );

    blocTest<CargoCubit, CargoState>(
      'toggleExpanded: sets expandedId on first call',
      build: () => CargoCubit(GetCargosUsecase(repo)),
      act: (c) => c.toggleExpanded(1),
      expect: () => [
        isA<CargoState>().having((s) => s.expandedId, 'expandedId', 1),
      ],
    );

    blocTest<CargoCubit, CargoState>(
      'toggleExpanded: clears expandedId when toggled again',
      build: () => CargoCubit(GetCargosUsecase(repo)),
      act: (c) async {
        c.toggleExpanded(1);
        c.toggleExpanded(1);
      },
      expect: () => [
        isA<CargoState>().having((s) => s.expandedId, 'id=1', 1),
        isA<CargoState>().having((s) => s.expandedId, 'id=null', null),
      ],
    );
  });

  // ─── FlightCubit ────────────────────────────────────────────────────────────

  group('FlightCubit', () {
    late MockFlightRepo repo;

    setUp(() => repo = MockFlightRepo());

    test('initial state has correct defaults', () {
      final cubit = FlightCubit(GetFlightsUsecase(repo));
      expect(cubit.state.status, FlightLoadStatus.initial);
      expect(cubit.state.selectedTab, FlightTab.active);
      expect(cubit.state.selectedFlight, isNull);
      cubit.close();
    });

    blocTest<FlightCubit, FlightState>(
      'loadFlights: emits loading → success',
      build: () {
        when(() => repo.getFlights(any()))
            .thenAnswer((_) async => DataSuccess([_flight]));
        return FlightCubit(GetFlightsUsecase(repo));
      },
      act: (c) => c.loadFlights(),
      expect: () => [
        isA<FlightState>().having((s) => s.status, 'loading', FlightLoadStatus.loading),
        isA<FlightState>()
            .having((s) => s.status, 'success', FlightLoadStatus.success)
            .having((s) => s.flights, 'flights', [_flight]),
      ],
    );

    blocTest<FlightCubit, FlightState>(
      'selectTab: changes the active tab',
      build: () => FlightCubit(GetFlightsUsecase(repo)),
      act: (c) => c.selectTab(FlightTab.completed),
      expect: () => [
        isA<FlightState>().having((s) => s.selectedTab, 'tab', FlightTab.completed),
      ],
    );

    blocTest<FlightCubit, FlightState>(
      'selectFlight: sets then clears flight',
      build: () => FlightCubit(GetFlightsUsecase(repo)),
      act: (c) async {
        c.selectFlight(_flight);
        c.selectFlight(null);
      },
      expect: () => [
        isA<FlightState>().having((s) => s.selectedFlight, 'set', _flight),
        isA<FlightState>().having((s) => s.selectedFlight, 'cleared', null),
      ],
    );

    test('filtered: returns scheduled flights under active tab', () {
      final state = FlightState(
        flights: [_flight],
        selectedTab: FlightTab.active,
      );
      expect(state.filtered, [_flight]);
    });

    test('filtered: returns empty for completed tab when flight is scheduled', () {
      final state = FlightState(
        flights: [_flight],
        selectedTab: FlightTab.completed,
      );
      expect(state.filtered, isEmpty);
    });
  });

  // ─── ClientCubit ────────────────────────────────────────────────────────────

  group('ClientCubit', () {
    late MockClientRepo repo;

    setUp(() => repo = MockClientRepo());

    test('initial state has correct defaults', () {
      final cubit = ClientCubit(GetClientsUsecase(repo));
      expect(cubit.state.status, ClientStStatus.initial);
      expect(cubit.state.clients, isEmpty);
      cubit.close();
    });

    blocTest<ClientCubit, ClientState>(
      'getClients: emits loading → success',
      build: () {
        when(() => repo.getClients())
            .thenAnswer((_) async => const DataSuccess([_client]));
        return ClientCubit(GetClientsUsecase(repo));
      },
      act: (c) => c.getClients(),
      expect: () => [
        isA<ClientState>().having((s) => s.status, 'loading', ClientStStatus.loading),
        isA<ClientState>()
            .having((s) => s.status, 'success', ClientStStatus.success)
            .having((s) => s.clients, 'clients', [_client]),
      ],
    );

    blocTest<ClientCubit, ClientState>(
      'getClients: emits error on failure',
      build: () {
        when(() => repo.getClients())
            .thenAnswer((_) async => const DataFailed('Server error'));
        return ClientCubit(GetClientsUsecase(repo));
      },
      act: (c) => c.getClients(),
      expect: () => [
        isA<ClientState>().having((s) => s.status, 'loading', ClientStStatus.loading),
        isA<ClientState>().having((s) => s.status, 'error', ClientStStatus.error),
      ],
    );
  });

  // ─── DestinationCubit ───────────────────────────────────────────────────────

  group('DestinationCubit', () {
    late MockDestinationRepo repo;

    setUp(() => repo = MockDestinationRepo());

    test('initial state has correct defaults', () {
      final cubit = DestinationCubit(GetDestinationsUsecase(repo));
      expect(cubit.state.status, DestinationStatus.initial);
      expect(cubit.state.destinations, isEmpty);
      cubit.close();
    });

    blocTest<DestinationCubit, DestinationState>(
      'loadDestinations: emits loading → success',
      build: () {
        when(() => repo.getDestinations())
            .thenAnswer((_) async => const DataSuccess([_destination]));
        return DestinationCubit(GetDestinationsUsecase(repo));
      },
      act: (c) => c.loadDestinations(),
      expect: () => [
        isA<DestinationState>().having((s) => s.status, 'loading', DestinationStatus.loading),
        isA<DestinationState>()
            .having((s) => s.status, 'success', DestinationStatus.success)
            .having((s) => s.destinations, 'dests', [_destination]),
      ],
    );
  });

  // ─── WorkerCubit ────────────────────────────────────────────────────────────

  group('WorkerCubit', () {
    late MockWorkerRepo repo;

    setUp(() => repo = MockWorkerRepo());

    test('initial state has correct defaults', () {
      final cubit = WorkerCubit(GetWorkersUsecase(repo));
      expect(cubit.state.status, WorkerLoadStatus.initial);
      expect(cubit.state.workers, isEmpty);
      cubit.close();
    });

    blocTest<WorkerCubit, WorkerState>(
      'loadWorkers: emits loading → success',
      build: () {
        when(() => repo.getWorkers())
            .thenAnswer((_) async => const DataSuccess([_worker]));
        return WorkerCubit(GetWorkersUsecase(repo));
      },
      act: (c) => c.loadWorkers(),
      expect: () => [
        isA<WorkerState>().having((s) => s.status, 'loading', WorkerLoadStatus.loading),
        isA<WorkerState>()
            .having((s) => s.status, 'success', WorkerLoadStatus.success)
            .having((s) => s.workers, 'workers', [_worker]),
      ],
    );
  });

  // ─── DrawerCubit ─────────────────────────────────────────────────────────────

  group('DrawerCubit', () {
    test('initial index is 0 and not expanded', () {
      final cubit = DrawerCubit();
      expect(cubit.index, 0);
      expect(cubit.isExpanded, false);
      cubit.close();
    });

    blocTest<DrawerCubit, DrawerState>(
      'changeIndex: updates the nav index',
      build: () => DrawerCubit(),
      act: (c) => c.changeIndex(2),
      expect: () => [isA<DrawerState>().having((s) => s.index, 'index', 2)],
    );

    blocTest<DrawerCubit, DrawerState>(
      'changeIsExpanded: sets expanded to true',
      build: () => DrawerCubit(),
      act: (c) => c.changeIsExpanded(true),
      expect: () => [isA<DrawerState>().having((s) => s.isExpanded, 'expanded', true)],
    );
  });

  // ─── FlightItem model ────────────────────────────────────────────────────────

  group('FlightItem computed properties', () {
    final flight = FlightItem(
      id: 1,
      flightNumber: 'GJ0001',
      date: DateTime(2024),
      fromCode: 'XIY',
      toCode: 'SKD',
      workerName: 'Worker',
      status: FlightStatus.scheduled,
      manifest: const [
        ManifestItem(trackingNumber: 'A', weight: 10, price: 100, isPaid: true),
        ManifestItem(trackingNumber: 'B', weight: 20, price: 200),
      ],
    );

    test('totalWeight sums manifest weights', () => expect(flight.totalWeight, 30.0));
    test('totalAmount sums all prices', () => expect(flight.totalAmount, 300.0));
    test('paidAmount sums only paid items', () => expect(flight.paidAmount, 100.0));
    test('unpaidAmount equals total minus paid', () => expect(flight.unpaidAmount, 200.0));
  });
}
