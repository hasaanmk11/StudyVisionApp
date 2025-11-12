import 'package:app/features/home/domain/entity/room_entity.dart';

abstract class TrendingRoomRepo {
  Future<List<TrendingRoomEntity>> getTrendingRoom({String? userCategory});
}
