// ignore_for_file: public_member_api_docs, sort_constructors_first
part of 'drawer_cubit.dart';

class DrawerState extends Equatable {
  const DrawerState({this.screen, this.index = 0, this.isExpanded = false});
  final int index;
  final Widget? screen;
  final bool isExpanded;

  @override
  List<Object> get props => [index, isExpanded, screen ?? Object()];

  DrawerState copyWith({int? index, Widget? screen, bool? isExpanded}) {
    return DrawerState(
      index: index ?? this.index,
      screen: screen ?? this.screen,
      isExpanded: isExpanded ?? this.isExpanded,
    );
  }
}
