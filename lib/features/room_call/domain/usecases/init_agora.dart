import 'package:agora_rtc_engine/agora_rtc_engine.dart';
import 'package:app/features/room_call/domain/repositories/video_call_repo.dart';


class InitAgora {
  final VideoCallRepository repository;
  InitAgora(this.repository);

  Future<RtcEngine> call(String appId) {
    return repository.initAgora(appId); 
  }
}
