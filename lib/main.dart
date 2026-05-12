import 'package:air_cargo_front/core/di/injection.dart';
import 'package:air_cargo_front/core/theme/app_theme.dart';
import 'package:air_cargo_front/src/features/admin/presentation/cubit/worker_cubit.dart';
import 'package:air_cargo_front/src/features/cargo/presentation/cubit/cargo_cubit.dart';
import 'package:air_cargo_front/src/features/client/presentation/cubit/client_cubit.dart';
import 'package:air_cargo_front/src/features/destinations/presentation/cubit/destination_cubit.dart';
import 'package:air_cargo_front/src/features/flight/presentation/cubit/flight_cubit.dart';
import 'package:air_cargo_front/src/home/presentation/bloc/drawer_cubit.dart';
import 'package:air_cargo_front/src/home/presentation/home.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() {
  setupDi();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => DrawerCubit()),
        BlocProvider(create: (_) => sl<CargoCubit>()),
        BlocProvider(create: (_) => sl<FlightCubit>()),
        BlocProvider(create: (_) => sl<ClientCubit>()),
        BlocProvider(create: (_) => sl<DestinationCubit>()),
        BlocProvider(create: (_) => sl<WorkerCubit>()),
      ],
      child: MaterialApp(
        theme: AppThemeX.dark,
        debugShowCheckedModeBanner: false,
        home: const Home(),
      ),
    );
  }
}
