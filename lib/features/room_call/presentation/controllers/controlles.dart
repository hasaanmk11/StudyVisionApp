import 'package:app/features/room_call/domain/usecases/end_call.dart';
import 'package:app/features/room_call/domain/usecases/mute_call.dart';
import 'package:app/features/room_call/domain/usecases/strat_call.dart';
import 'package:app/features/room_call/domain/usecases/swich_camara.dart';
import 'package:flutter/foundation.dart';
import 'package:app/features/room_call/domain/entities/call_entities.dart';


class CallController extends ChangeNotifier {
  final StartCall startCallUseCase;
  final EndCall endCallUseCase;
  final MuteAudio muteAudioUseCase;
  final SwitchCamera switchCameraUseCase;
  final Stream<CallEntity> callStream;

  bool _isMuted = false;
  bool get isMuted => _isMuted;

  bool _inCall = false;
  bool get inCall => _inCall;

  int? _remoteUid;
  int? get remoteUid => _remoteUid;

  bool _localJoined = false;
  bool get localJoined => _localJoined;

  CallController({
    required this.startCallUseCase,
    required this.endCallUseCase,
    required this.muteAudioUseCase,
    required this.switchCameraUseCase,
    required this.callStream,
  }) {
    // Listen to repository events
    callStream.listen((event) {
      _remoteUid = event.remoteUid;
      _isMuted = event.isMuted;
      _localJoined = true;
      notifyListeners();
    });
  }

  Future<void> startCall(String channelId) async {
    await startCallUseCase.call(channelId);
    _inCall = true;
    notifyListeners();
  }

  Future<void> endCall(String channelId) async {
    await endCallUseCase.call(channelId);
    _inCall = false;
    notifyListeners();
  }

  Future<void> toggleMute() async {
    _isMuted = !_isMuted;
    await muteAudioUseCase.call(_isMuted);
    notifyListeners();
  }

  Future<void> switchCamera() async {
    await switchCameraUseCase.call();
    notifyListeners();
  }
}
