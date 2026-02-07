import 'package:auto_go_router/auto_go_router.dart';
import 'package:flutter/material.dart' hide PageRoute;
import 'package:go_router/go_router.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

// Simple Counter Bloc for demonstration
abstract class CounterEvent {}

class IncrementEvent extends CounterEvent {}

class DecrementEvent extends CounterEvent {}

class CounterBloc extends Bloc<CounterEvent, int> {
  CounterBloc() : super(0) {
    on<IncrementEvent>((event, emit) => emit(state + 1));
    on<DecrementEvent>((event, emit) => emit(state - 1));
  }
}

/// Counter page demonstrating Bloc wrapper.
///
/// Generated route:
/// - path: '/counter'
/// - name: 'Counter'
///
/// The `wrapWithBloc` tells the generator to wrap the page with BlocProvider.
///
/// Generated builder:
/// ```dart
/// builder: (context, state) {
///   return BlocProvider(
///     create: (context) => CounterBloc(),
///     child: CounterPage(),
///   );
/// }
/// ```
@PageRoute(wrapWithBloc: 'CounterBloc')
class CounterPage extends StatelessWidget {
  const CounterPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Counter (with Bloc)'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('Counter Value:', style: TextStyle(fontSize: 18)),
            const SizedBox(height: 8),
            BlocBuilder<CounterBloc, int>(
              builder: (context, count) {
                return Text(
                  '$count',
                  style: const TextStyle(
                    fontSize: 48,
                    fontWeight: FontWeight.bold,
                  ),
                );
              },
            ),
            const SizedBox(height: 32),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                FloatingActionButton(
                  heroTag: 'decrement',
                  onPressed:
                      () => context.read<CounterBloc>().add(DecrementEvent()),
                  child: const Icon(Icons.remove),
                ),
                const SizedBox(width: 24),
                FloatingActionButton(
                  heroTag: 'increment',
                  onPressed:
                      () => context.read<CounterBloc>().add(IncrementEvent()),
                  child: const Icon(Icons.add),
                ),
              ],
            ),
            const SizedBox(height: 48),
            const Text(
              'This page is wrapped with BlocProvider<CounterBloc>',
              style: TextStyle(fontStyle: FontStyle.italic),
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () => context.pop(),
              child: const Text('Go Back'),
            ),
          ],
        ),
      ),
    );
  }
}
