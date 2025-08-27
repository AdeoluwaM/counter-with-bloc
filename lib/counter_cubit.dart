/*
* CUBIT: is a simplified version of BLoC for easy state management
*
*  */

import 'dart:developer';

import 'package:flutter_bloc/flutter_bloc.dart';

class CounterCubit extends Cubit<int> {
  CounterCubit(super.initialState);

  // Increment
  void increment () {
    emit(state +1);
  }

  // Decrement
  void decrement () {
    emit(state -1);
  }

  @override
  void onChange(Change<int> change) {
    log('Counter has reached ${state}');
    // print(change);
    // TODO: implement onChange
    super.onChange(change);
  }
}