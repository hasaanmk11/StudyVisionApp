import 'package:app/features/room_call/data/datasources/aroga_remote_data_source.dart';
import 'package:app/features/room_call/domain/entities/call_entities.dart';
import 'package:app/features/room_call/domain/repositories/call_repo.dart';

class CallRepositoryImpl implements CallRepository {
  final AgoraRemoteDataSource remote;

  CallRepositoryImpl(this.remote);

  @override
  Future<void> startCall(String channelId) => remote.startCall(channelId);

  @override
  Future<void> endCall(String channelId) => remote.endCall(channelId);

  @override
  Future<void> muteAudio(bool mute) => remote.muteAudio(mute);

  @override
  Future<void> switchCamera() => remote.switchCamera();

  @override
  Stream<CallEntity> get onCallUpdated => remote.onCallUpdated;
}
