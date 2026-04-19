import 'package:air_cargo_front/src/home/presentation/bloc/drawer_cubit.dart';
import 'package:air_cargo_front/src/home/presentation/home.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => DrawerCubit()),
        // BlocProvider(create: (context) => SubjectBloc()),
      ],
      child: MaterialApp(debugShowCheckedModeBanner: false, home: const Home()),
    );
  }
}
