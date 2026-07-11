

import 'package:batman_bloc/bloc/counter_event.dart';
import 'package:batman_bloc/bloc/counter_state.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';

class CounterBloc extends HydratedBloc<CounterEvent, CounterState> {
  CounterBloc() : super(const CounterState()) {
    on<CounterIncrementPressed>((event, emit) {
      emit(state.copyWith(count: state.count +1));
    });

    on<CounterDecrementPressed>((event,emit){
      emit(state.copyWith(count: state.count -1));
    });

    on<CounterResetPressed>((event, emit){
      emit(CounterState());
    });
  }
  
  @override
    CounterState? fromJson(Map<String, dynamic> json) {
    try {
      return CounterState.fromJson(json);
    } catch (_) {
      return null; // null tells HydratedBloc "ignore cache, use initial state"
    }
  }
@override
  Map<String, dynamic>? toJson(CounterState state) => state.toJson();
  }
