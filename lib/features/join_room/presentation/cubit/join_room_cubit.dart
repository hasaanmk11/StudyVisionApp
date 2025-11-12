import 'package:bloc/bloc.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:meta/meta.dart';

part 'join_room_state.dart';

class JoinRoomCubit extends Cubit<JoinRoomState> {
  JoinRoomCubit() : super(JoinRoomInitial());

  final currentUserId = FirebaseAuth.instance.currentUser?.uid;

  Future<void> sendJoinRequest(String roomName) async {
    emit(JoinRoomLoading());

    try {
      final roomRef =
          FirebaseFirestore.instance.collection("rooms").doc(roomName);
      final snapshot = await roomRef.get();

      if (!snapshot.exists) {
        emit(JoinRoomError("Room '$roomName' does not exist"));
        return;
      }

      final data = snapshot.data();
      final bool? isLive = data?['isLive'] as bool?;
      if (isLive == null || isLive == false) {
        emit(JoinRoomError("Room '$roomName' is not live"));
        return;
      }

      if (currentUserId != null) {
        await roomRef.update({
          'joinRequests': FieldValue.arrayUnion([currentUserId]),
        });
        emit(JoinRoomRequestSent());
      }
    } catch (e) {
      emit(JoinRoomError("Something went wrong: $e"));
    }
  }
}
