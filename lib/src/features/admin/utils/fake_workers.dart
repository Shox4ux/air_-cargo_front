import 'package:air_cargo_front/src/features/admin/data/model/worker_model.dart';

const List<WorkerModel> fakeWorkers = [
  WorkerModel(
    id: 101,
    name: 'Viktor Reznov',
    role: 'Pilot',
    status: WorkerStatus.onFlight,
    email: 'v.reznov@aerotrack.com',
    phone: '+998 90 123 45 67',
    location: 'Tashkent (TAS)',
  ),
  WorkerModel(
    id: 102,
    name: 'Elena Petrova',
    role: 'Logistics Manager',
    status: WorkerStatus.active,
    email: 'e.petrova@aerotrack.com',
    phone: '+998 94 987 65 43',
    location: 'Xian (XIY)',
  ),
  WorkerModel(
    id: 103,
    name: 'Zhang Wei',
    role: 'Warehouse Supervisor',
    status: WorkerStatus.active,
    email: 'z.wei@aerotrack.cn',
    phone: '+86 21 5555 0192',
    location: 'Guangzhou (CAN)',
  ),
  WorkerModel(
    id: 104,
    name: 'Arthur Morgan',
    role: 'Ground Crew',
    status: WorkerStatus.resting,
    email: 'a.morgan@aerotrack.com',
    phone: '+998 93 444 22 11',
    location: 'Tashkent (TAS)',
  ),
  WorkerModel(
    id: 105,
    name: 'Sofia Ivanova',
    role: 'Pilot',
    status: WorkerStatus.active,
    email: 's.ivanova@aerotrack.com',
    phone: '+998 90 777 88 99',
    location: 'Samarkand (SKD)',
  ),
];
