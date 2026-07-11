

import 'package:equatable/equatable.dart';

sealed class CounterEvent extends Equatable {
  const CounterEvent();
  @override
  List<Object?> get props => [];
}


class CounterIncrementPressed extends CounterEvent {
  const CounterIncrementPressed();
}
class CounterDecrementPressed extends CounterEvent {
  const CounterDecrementPressed();
}

class CounterResetPressed extends CounterEvent {
  const CounterResetPressed();
}