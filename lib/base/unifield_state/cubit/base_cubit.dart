import 'package:demo_bloc/base/unifield_state/state/base_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

abstract class BaseCubit<T extends BaseState> extends Cubit<T> {
  BaseCubit(T initialState) : super(initialState);

  void showLoading() {
    emit(state.copyWith(isLoading: true) as T);
  }

  void showError(String message) {
    emit(state.copyWith(error: message, isLoading: false) as T);
  }
}
