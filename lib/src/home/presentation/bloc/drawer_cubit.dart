import 'package:air_cargo_front/src/features/cargo/presentation/cargo_status.dart';
import 'package:air_cargo_front/src/utils/consts/app_colors.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

part 'drawer_state.dart';

class DrawerCubit extends Cubit<DrawerState> {
  DrawerCubit() : super(DrawerState(index: 0, screen: CargoStatus()));

  void changeIndex(int index) {
    var newState = state.copyWith(index: index);
    emit(newState);
  }

  void changeScreen(Widget screen) {
    var newState = state.copyWith(screen: screen, isExpanded: false);
    emit(newState);
  }

  void changeIsExpanded(bool isExpanded) {
    var newState = state.copyWith(isExpanded: isExpanded);
    emit(newState);
  }

  int get index => state.index;

  bool get isExpanded => state.isExpanded;

  Widget get screen => state.screen ?? Container(color: AppColors.red);
}
