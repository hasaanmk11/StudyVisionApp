import 'package:agora_rtc_engine/agora_rtc_engine.dart';
import 'package:app/features/room_call/data/datasources/video-call_datasource.dart';
import 'package:app/features/room_call/domain/repositories/video_call_repo.dart';

class VideoCallRepositoryImpl implements VideoCallRepository {
  final VideoCallRemoteDataSource remoteDataSource;

  VideoCallRepositoryImpl(this.remoteDataSource);

  @override
  Future<RtcEngine> initAgora(String appId) async {
    await remoteDataSource.initAgora(appId);
    return remoteDataSource.engine; 
  }

  @override
  Future<void> joinChannel(String token, String channelId, int uid) =>
      remoteDataSource.joinChannel(
          token: token, channelId: channelId, uid: uid);

  @override
  Future<void> leaveChannel() => remoteDataSource.leaveChannel();

  @override
  Future<void> toggleMic(bool enabled) => remoteDataSource.toggleMic(enabled);

  @override
  Future<void> toggleCamera(bool enabled) =>
      remoteDataSource.toggleCamera(enabled);
}
