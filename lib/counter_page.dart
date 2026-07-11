import 'dart:math';

import 'package:batman_bloc/bloc/counter_bloc.dart';
import 'package:batman_bloc/bloc/counter_event.dart';
import 'package:batman_bloc/bloc/counter_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';

class CounterPage extends StatelessWidget {
  const CounterPage({super.key});

  @override
  Widget build(BuildContext context) {
    final counterBloc = context.read<CounterBloc>();
    return Scaffold(
      appBar: AppBar(title: Text('Batman Counter'), centerTitle: true),
      floatingActionButton: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          FloatingActionButton(
            onPressed: () {
              counterBloc.add(CounterIncrementPressed());
            },
            child: Icon(Icons.add),
          ),
          SizedBox(height: 10),
          FloatingActionButton(
            onPressed: () {
              counterBloc.add(CounterDecrementPressed());
            },
            child: Icon(Icons.remove),
          ),
          SizedBox(height: 10),
          FloatingActionButton(
            onPressed: () {
              counterBloc.add(CounterResetPressed());
            },
            child: Icon(Icons.delete),
          ),
        ],
      ),
      body: Center( 
        child: BlocBuilder<CounterBloc, CounterState>(
          builder: ((context, state) {
            return Stack(
              alignment: Alignment.center,
              clipBehavior: Clip.none,
              children: [
                for (int index = 0; index < state.count; index++)
                  Positioned(
                    left: Random().nextInt(250).toDouble(),
                    top: Random().nextInt(250).toDouble(),
                    child: SizedBox(
                      height: 100,
                      width: 100,
                      child: SvgPicture.asset('assets/batman.svg'),
                    ),
                  ),
              ],
            );
          }),
        ),
      ),
    );
  }
}
