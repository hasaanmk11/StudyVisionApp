import 'package:app/features/create_room/data/model/study_room.dart';
import 'package:bloc/bloc.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:meta/meta.dart';

part 'schedule_meet_state.dart';

class ScheduleMeetCubit extends Cubit<ScheduleMeetState> {
  ScheduleMeetCubit() : super(ScheduleMeetInitial());

  Future<void> scheduleMeet(RoomModel room) async {
    await FirebaseFirestore.instance
        .collection('rooms')
        .doc(room.roomName)
        .set(room.toMap());
  }
}
