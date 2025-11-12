import 'package:app/core/firebase/fire_store.dart';
import 'package:app/core/firebase/get_current_user_id.dart';
import 'package:bloc/bloc.dart';

part 'created_room_state.dart';

class CreatedRoomCubit extends Cubit<CreatedRoomState> {
  CreatedRoomCubit() : super(CreatedRoomInitial());

  Future<void> getTotalCreatedRooms() async {
    try {
      final userId = GetCurrentUserId.currentUserId;
      print("👤 Current User ID: $userId");

      final snapshot = await FireStore.fireStore.collection("rooms").get();

      int createdCount = 0;
      for (var doc in snapshot.docs) {
        final data = doc.data();
        if (data['createdBy'] == userId) {
          createdCount++;
        }
      }

      emit(CreatedRoomState(createdCount));
    } catch (e) {
      print("🔥 Error fetching created rooms: $e");
      emit(CreatedRoomState(0));
    }
  }
}
