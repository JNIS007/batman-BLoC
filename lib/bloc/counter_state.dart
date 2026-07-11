

import 'package:equatable/equatable.dart';

final class CounterState extends Equatable {
  final int count;

  const CounterState({this.count = 0});

  CounterState copyWith({int? count}) {
    return CounterState(count: count ?? this.count);
  }


  factory CounterState.fromJson(Map<String, dynamic> json) {
    return CounterState(count: json['count'] as int? ?? 0);
  }
    Map<String, dynamic> toJson() => {'count': count};

  
  @override
  List<Object?> get props => [count];
}