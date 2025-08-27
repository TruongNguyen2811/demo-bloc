import 'package:demo_bloc/base/view/base_view.dart';
import 'package:demo_bloc/src/home/cubit/home_cubit.dart';
import 'package:demo_bloc/src/home/state/home_state.dart';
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
