import 'package:app/features/room_call/domain/repositories/call_repo.dart';



class MuteAudio {
  final CallRepository repository;
  MuteAudio(this.repository);

  Future<void> call(bool mute) async {
    return repository.muteAudio(mute);
  }
}
