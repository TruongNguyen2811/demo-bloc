import 'package:demo_bloc/base/unifield_state/cubit/base_cubit.dart';
import 'package:demo_bloc/base/unifield_state/state/base_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

abstract class BaseViewStateful<C extends BaseCubit<S>, S extends BaseState>
    extends StatefulWidget {
  const BaseViewStateful({super.key});

  @override
  BaseViewState<C, S> createState();
}

abstract class BaseViewState<C extends BaseCubit<S>, S extends BaseState>
    extends State<BaseViewStateful<C, S>> {
  late final C cubit;

  /// subclass override để tạo cubit
  C createCubit();

  /// override nếu muốn xử lý khi init
  @mustCallSuper
  void initData() {}

  Widget buildLoading(BuildContext context) =>
      const Center(child: CircularProgressIndicator());

  Widget buildError(BuildContext context, String message) =>
      Center(child: Text(message));

  Widget buildContent(BuildContext context, S state);

  @override
  void initState() {
    super.initState();
    cubit = createCubit(); // tạo cubit ở đây
    initData();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider<C>.value(
      value: cubit,
      child: BlocBuilder<C, S>(
        builder: (context, state) {
          if (state.isLoading) {
            return buildLoading(context);
          } else if (state.error != null) {
            return buildError(context, state.error!);
          }
          return buildContent(context, state);
        },
      ),
    );
  }

}
