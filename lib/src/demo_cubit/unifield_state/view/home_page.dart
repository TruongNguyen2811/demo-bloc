import 'package:demo_bloc/base/unifield_state/view/base_view.dart';
import 'package:demo_bloc/src/demo_cubit/unifield_state/cubit/home_cubit.dart';
import 'package:demo_bloc/src/demo_cubit/unifield_state/state/home_state.dart';
import 'package:flutter/material.dart';

class HomePage extends BaseViewStateful<HomeCubit, HomeState> {
  const HomePage({super.key});

  @override
  BaseViewState<HomeCubit, HomeState> createState() => _HomePageState();
}

class _HomePageState extends BaseViewState<HomeCubit, HomeState> {
  @override
  HomeCubit createCubit() => HomeCubit();

  @override
  Widget buildContent(BuildContext context, HomeState state) {
    return Scaffold(
      appBar: AppBar(title: const Text("Home")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Counter: ${state.count}"),
            ElevatedButton(
              onPressed: () => cubit.increment(),
              child: const Text("+"),
            ),
            const SizedBox(height: 4,),
            ElevatedButton(
              onPressed: () => cubit.decrement(),
              child: const Text("-"),
            ),
          ],
        ),
      ),
    );
  }
}
