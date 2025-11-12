

import 'package:app/features/create_room/domain/entities/study_room_model.dart';
import 'package:app/features/create_room/domain/repositories/study_room_repository_impl.dart';

class CreateRoomUseCase {
  final RoomRepository repository;

  CreateRoomUseCase(this.repository);

  Future<void> call(Room room) async {
    await repository.createRoom(room);
  }
}
