import 'package:demo_bloc/src/demo_cubit/mutiple_state/cubit/home_cubit_multiple.dart';
import 'package:flutter/material.dart';
import 'package:demo_bloc/base/multiple_state/state/base_multiple_state.dart';
import 'package:demo_bloc/base/multiple_state/view/base_multiple_view.dart';

class HomeMultipleView extends BaseMultipleView<HomeMultipleCubit, BaseMultipleState> {
  const HomeMultipleView({super.key});

  @override
  BaseMultipleViewState<HomeMultipleCubit, BaseMultipleState> createState() =>
      _HomeViewState();
}

class _HomeViewState
    extends BaseMultipleViewState<HomeMultipleCubit, BaseMultipleState> {
  @override
  HomeMultipleCubit createCubit() => HomeMultipleCubit()..fetchData();

  @override
  Widget buildSuccess(BuildContext context, SuccessState state) {
    final items = state.data as List<String>;
    return Scaffold(
      appBar: AppBar(title: Text('hihi'),),
      body: ListView.builder(
        itemCount: items.length,
        itemBuilder: (_, i) => ListTile(title: Text(items[i])),
      ),
    );
  }
}
