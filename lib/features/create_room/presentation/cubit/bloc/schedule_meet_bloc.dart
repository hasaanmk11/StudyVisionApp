import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'schedule_meet_event.dart';
part 'schedule_meet_state.dart';

class ScheduleMeetBloc extends Bloc<ScheduleMeetEvent, ScheduleMeetState> {
  ScheduleMeetBloc() : super(ScheduleMeetInitial()) {
    on<ScheduleMeetEvent>((event, emit) {
    
    });
  }
}
