import 'package:app/features/room_call/domain/repositories/video_call_repo.dart';



class JoinChannel {
  final VideoCallRepository repository;
  JoinChannel(this.repository);

  Future<void> call({
    required String token,
    required String channelId,
    required int uid,
  }) {
    return repository.joinChannel(token, channelId, uid);
  }
}
