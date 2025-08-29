import 'package:demo_bloc/base/unifield_state/cubit/base_cubit.dart';
import 'package:demo_bloc/src/demo_cubit/unifield_state/state/home_state.dart';

class HomeCubit extends BaseCubit<HomeState> {
  HomeCubit() : super(const HomeState(count: 0,));

  void increment() => emit(state.copyWith(count: state.count + 1));
  void decrement() => emit(state.copyWith(count: state.count - 1));
}