import 'package:app/features/room_call/domain/repositories/call_repo.dart';

class EndCall {
  final CallRepository repository;
  EndCall(this.repository);

  Future<void> call(String channelId) async {
    return repository.endCall(channelId);
  }
}
