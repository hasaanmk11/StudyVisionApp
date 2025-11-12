

import 'package:app/features/room_call/domain/repositories/call_repo.dart';

class StartCall {
  final CallRepository repository;
  StartCall(this.repository);

  Future<void> call(String channelId) async {
    return repository.startCall(channelId);
  }
}
