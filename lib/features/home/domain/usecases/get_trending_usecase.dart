// domain/usecases/get_public_rooms.dart
import 'package:app/features/home/domain/entity/room_entity.dart';


import '../repository/trending_room_repo.dart';

class GetPublicRooms {
  final TrendingRoomRepo repository;

  GetPublicRooms(this.repository);

  Future<List<TrendingRoomEntity>> call({String? userCategory}) {
    return repository.getTrendingRoom(userCategory: userCategory);
  }
}
