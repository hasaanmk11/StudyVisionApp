import 'package:app/features/room_call/domain/repositories/video_call_repo.dart';


class LeaveChannel {
  final VideoCallRepository repository;
  LeaveChannel(this.repository);

  Future<void> call() {
    return repository.leaveChannel();
  }
}
