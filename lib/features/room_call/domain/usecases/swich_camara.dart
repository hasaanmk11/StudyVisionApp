import 'package:app/features/room_call/domain/repositories/call_repo.dart';

class SwitchCamera {
  final CallRepository repository;
  SwitchCamera(this.repository);

  Future<void> call() async {
    return repository.switchCamera();
  }
}
