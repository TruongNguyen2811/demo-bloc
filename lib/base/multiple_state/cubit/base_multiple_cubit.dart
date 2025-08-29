import 'package:demo_bloc/base/multiple_state/state/base_multiple_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

abstract class BaseMultipleCubit<S extends BaseMultipleState> extends Cubit<S> {
  BaseMultipleCubit(S initialState) : super(initialState);

  void showLoading() => emit(LoadingState() as S);

  void showError(String message) => emit(ErrorState(message) as S);

  void showSuccess<T>(T data) => emit(SuccessState<T>(data) as S);
}
