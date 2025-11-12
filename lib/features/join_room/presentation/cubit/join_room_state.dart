part of 'join_room_cubit.dart';

@immutable
abstract class JoinRoomState {}

class JoinRoomInitial extends JoinRoomState {}

class JoinRoomLoading extends JoinRoomState {}

class JoinRoomRequestSent extends JoinRoomState {}

class JoinRoomError extends JoinRoomState {
  final String message;
  JoinRoomError(this.message);
}
