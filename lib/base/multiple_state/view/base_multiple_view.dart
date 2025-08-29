import 'package:demo_bloc/base/multiple_state/cubit/base_multiple_cubit.dart';
import 'package:demo_bloc/base/multiple_state/state/base_multiple_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

abstract class BaseMultipleView<C extends BaseMultipleCubit<S>,
    S extends BaseMultipleState> extends StatefulWidget {
  const BaseMultipleView({super.key});

  @override
  BaseMultipleViewState<C, S> createState();
}

abstract class BaseMultipleViewState<C extends BaseMultipleCubit<S>,
    S extends BaseMultipleState> extends State<BaseMultipleView<C, S>> {
  late final C cubit;

  /// subclass override để tạo cubit
  C createCubit();

  /// override nếu muốn xử lý khi init
  @mustCallSuper
  void initData() {}

  @override
  void initState() {
    super.initState();
    cubit = createCubit();
    initData();
  }

  @override
  void dispose() {
    cubit.close();
    super.dispose();
  }

  /// UI cho từng state
  Widget buildInitial(BuildContext context, InitialState state) =>
      const SizedBox();

  Widget buildLoading(BuildContext context, LoadingState state) =>
      const Center(child: CircularProgressIndicator());

  Widget buildError(BuildContext context, ErrorState state) =>
      Center(child: Text(state.message));

  Widget buildSuccess(BuildContext context, SuccessState state);

  @override
  Widget build(BuildContext context) {
    return BlocProvider<C>(
      create: (_) => cubit,
      child: BlocConsumer<C, S>(
        listener: (context, state) {},
        builder: (context, state) {
          if (state is InitialState) return buildInitial(context, state);
          if (state is LoadingState) return buildLoading(context, state);
          if (state is ErrorState) return buildError(context, state);
          if (state is SuccessState) return buildSuccess(context, state);
          return const SizedBox(); // fallback
        },
      ),
    );
  }
}
