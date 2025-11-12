import 'package:app/features/create_room/domain/entities/study_room_model.dart';

abstract class RoomRepository {
  Future<void> createRoom(Room room);
}
