import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:move_app/features/home/presentation/cubit/home_cubit.dart';
import 'package:move_app/features/home/presentation/widgets/homecontnet.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocBuilder<HomeCubit, HomeState>(
        builder: (context, state) {
          return switch (state) {
            HomeInitial() => const SizedBox.shrink(),

            Homeloading() => const Center(child: CircularProgressIndicator()),

            Homesucsess() => Homecontnet(movies: state.moveentity,),

            HomeError() => Center(child: Text(state.message)),
          };
        },
      ),
    );
  }
}
