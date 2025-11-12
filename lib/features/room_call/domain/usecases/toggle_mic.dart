import 'package:app/features/room_call/domain/repositories/video_call_repo.dart';



class ToggleMic {
  final VideoCallRepository repository;
  ToggleMic(this.repository);

  Future<void> call(bool enabled) {
    return repository.toggleMic(enabled);
  }
}
