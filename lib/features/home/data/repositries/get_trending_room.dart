import 'package:app/features/home/data/datasources/get_trending_room_datasource.dart';
import 'package:app/features/home/domain/entity/room_entity.dart';
import 'package:app/features/home/domain/repository/trending_room_repo.dart';

class TrendingRoomRepoImpl implements TrendingRoomRepo {
  final TrendingRoomRemoteDataSource remoteDataSource;

  TrendingRoomRepoImpl(this.remoteDataSource);

  @override
  Future<List<TrendingRoomEntity>> getTrendingRoom(
      {String? userCategory}) async {
    final rooms = await remoteDataSource.fetchRooms(userCategory: userCategory);

    return rooms
        .map((room) => TrendingRoomEntity(
            id: room.id,
            roomName: room.roomName,
            tags: room.category,
            privacy: room.privacy,
            participants: room.participants,
            image: room.image,
            isLive: room.isLive))
        .toList();
  }
}
