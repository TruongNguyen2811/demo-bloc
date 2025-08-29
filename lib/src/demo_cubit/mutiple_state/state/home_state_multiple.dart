import 'package:demo_bloc/base/multiple_state/state/base_multiple_state.dart';

class HomeMultipleState extends BaseMultipleState {}

class HomeInitial extends HomeMultipleState {}

class HomeLoading extends HomeMultipleState {}

class HomeLoaded extends HomeMultipleState {
  final List<String> items;
  HomeLoaded(this.items);
}

class HomeError extends HomeMultipleState {
  final String message;
  HomeError(this.message);
}