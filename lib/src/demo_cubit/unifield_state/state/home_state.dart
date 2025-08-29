import 'package:demo_bloc/base/unifield_state/state/base_state.dart';

class HomeState extends BaseState {
  final int count;

  const HomeState({
    this.count = 0,
    bool isLoading = false,
    String? error,
  }) : super(isLoading: isLoading, error: error);

  @override
  HomeState copyWith({
    int? count,
    bool? isLoading,
    String? error,
  }) {
    return HomeState(
      count: count ?? this.count,
      isLoading: isLoading ?? this.isLoading,
      error: error,
    );
  }

  @override
  List<Object?> get props => [count, ...super.props];
}
