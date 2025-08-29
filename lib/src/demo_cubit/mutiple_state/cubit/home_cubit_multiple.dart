import 'package:demo_bloc/base/multiple_state/cubit/base_multiple_cubit.dart';
import 'package:demo_bloc/base/multiple_state/state/base_multiple_state.dart';
import 'package:demo_bloc/src/demo_cubit/mutiple_state/state/home_state_multiple.dart';

class HomeMultipleCubit extends BaseMultipleCubit<BaseMultipleState> {
  HomeMultipleCubit() : super(InitialState());

  void fetchData() async {
    showLoading();
    await Future.delayed(const Duration(seconds: 2));
    // giả sử gọi API thành công
    showSuccess<List<String>>(["Apple", "Banana", "Orange"]);
    // nếu lỗi thì: showError("Failed to fetch data");
  }
}
