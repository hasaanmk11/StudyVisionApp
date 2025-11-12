import 'package:app/features/create_room/data/datasource/room_remote_datasource.dart';
import 'package:app/features/create_room/data/model/study_room.dart';
import 'package:app/features/create_room/domain/entities/study_room_model.dart';
import 'package:app/features/create_room/domain/repositories/study_room_repository_impl.dart';

class RoomRepositoryImpl implements RoomRepository {
  final RoomRemoteDataSource remoteDataSource;

  RoomRepositoryImpl(this.remoteDataSource);

  @override
  Future<void> createRoom(Room room) async {
    final model = RoomModel(
        roomName: room.roomName,
        description: room.description,
        createdBy: room.createdBy,
        privacy: room.privacy,
        allowPhotoShare: room.allowPhotoShare,
        enableVoiceChat: room.enableVoiceChat,
        enableDrawing: room.enableDrawing,
        enableVideoChat: room.enableVideoChat,
        maxParticipants: room.maxParticipants,
        tags: room.tags,
        startOption: room.startOption,
        scheduledDateTime: room.scheduledDateTime,
        image: room.image,
        isLive: room.isLive,
        isNotificationRed: true);
    await remoteDataSource.createRoom(model);
  }
}
