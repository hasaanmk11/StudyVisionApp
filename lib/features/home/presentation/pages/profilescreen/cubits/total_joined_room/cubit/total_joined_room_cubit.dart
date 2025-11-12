

import 'package:app/core/firebase/fire_store.dart';
import 'package:app/core/firebase/get_current_user_id.dart';
import 'package:bloc/bloc.dart';

part 'total_joined_room_state.dart';

class TotalJoinedRoomCubit extends Cubit<TotalJoinedRoomState> {
  TotalJoinedRoomCubit() : super(TotalJoinedRoomInitial());

  Future<void> getTotalJoinedRooms() async {
    final userId = GetCurrentUserId.currentUserId;
    print("👤 Current User ID: $userId");

    final snapshot = await FireStore.fireStore.collection("rooms").get();

    int joinedCount = 0;

    for (var doc in snapshot.docs) {
      final data = doc.data();

      final participants = List<String>.from(data['participants'] ?? []);

      if (participants.contains(userId)) {
        joinedCount++;
        print("✅ Joined Room: ${doc.id}");
      }
      emit(TotalJoinedRoomState(joinedCount));
    }
  }
}
