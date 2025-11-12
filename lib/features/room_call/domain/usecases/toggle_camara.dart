import 'package:app/features/room_call/domain/repositories/video_call_repo.dart';


class ToggleCamera {
  final VideoCallRepository repository;
  ToggleCamera(this.repository);

  Future<void> call(bool enabled) {
    return repository.toggleCamera(enabled);
  }
}
