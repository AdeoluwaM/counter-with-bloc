/*
* Responsible for passing the CounterCubit to the CounterView (UI)
* 
* use BLoC provider
* */

import 'package:counter_with_bloc/counter_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'counter_view.dart';

class CounterPage extends StatelessWidget {
  const CounterPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) {
        return CounterCubit(0);
      },
      child: BlocListener<CounterCubit, int>(
        listener: (context, state) {
          if (state == 10) {
            showDialog(
              context: context,
              builder: (context) {
                return AlertDialog(
                  title: Text('Counter reached 10'),
                  content: Text('Counter reached 10'),
                );
              },
            );
          } else if (state == 0) {
            showDialog(
              context: context,
              builder: (context) {
                return AlertDialog(
                  title: Text('Counter reached 0'),
                  content: Text('Counter reached 0'),
                );
              },
            );
          }
        },
        child: CounterView(),
      ),
    );
  }
}
