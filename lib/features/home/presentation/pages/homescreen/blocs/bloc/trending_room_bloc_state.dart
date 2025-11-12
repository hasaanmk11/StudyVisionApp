part of 'trending_room_bloc_bloc.dart';
abstract class TrendingRoomBlocState {}

final class TrendingRoomBlocInitial extends TrendingRoomBlocState {}

class TrendingBlocInitial extends TrendingRoomBlocState {}

class TrendingBlocLoading extends TrendingRoomBlocState {}

class TrendingBlocLoaded extends TrendingRoomBlocState {
  final List<TrendingRoomEntity> rooms;
  TrendingBlocLoaded(this.rooms);
}

class TrendingBlocError extends TrendingRoomBlocState {
  final String message;
  TrendingBlocError(this.message);
}
