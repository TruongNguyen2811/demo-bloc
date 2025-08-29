abstract class BaseMultipleState {}

class InitialState extends BaseMultipleState {}

class LoadingState extends BaseMultipleState {}

class ErrorState extends BaseMultipleState {
  final String message;
  ErrorState(this.message);
}

class SuccessState<T> extends BaseMultipleState {
  final T data;
  SuccessState(this.data);
}
