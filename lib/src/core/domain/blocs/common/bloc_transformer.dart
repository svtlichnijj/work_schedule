import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class BlocTransformer {
  static EventTransformer<T> debounceRestartable<T>(Duration duration) {
    return (events, mapper) => restartable<T>().call(debounceByTime(events, duration), mapper);
  }

  static Stream<T> debounceByTime<T>(Stream<T> source, Duration duration) async* {
    T? lastEvent;
    await for (final event in source) {
      if (event != null) {
        lastEvent = event;
        await Future.delayed(duration);
        yield lastEvent;
      }
    }
  }
}
