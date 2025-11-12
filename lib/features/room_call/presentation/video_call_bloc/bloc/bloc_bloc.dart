import 'dart:async';

import 'package:agora_rtc_engine/agora_rtc_engine.dart';

import 'package:app/features/room_call/data/datasources/video-call_datasource.dart';

import 'package:app/features/room_call/presentation/video_call_bloc/bloc/bloc_event.dart';
import 'package:app/features/room_call/presentation/video_call_bloc/bloc/bloc_state.dart';
import 'package:bloc/bloc.dart';

class VideCallBloc extends Bloc<VideoCallEvent, VideoCallState> {
  final VideoCallRemoteDataSource remoteDataSource;
  StreamSubscription<int?>? _remoteSub;
  RtcEngine get engine => remoteDataSource.engine;

  VideCallBloc(this.remoteDataSource) : super(VideoCallInitial()) {
    on<InitAgoraEvent>((event, emit) async {
      await remoteDataSource.initAgora(event.appId);

      _remoteSub = remoteDataSource.remoteUserStream.listen((uid) {
        if (uid != null) {
          add(RemoteUserJoinedEvent(uid));
        } else {
          add(RemoteUserLeftEvent());
        }
      });

      emit(VideoCallInitialized());
    });
    on<DeactivateUser>(
      (event, emit) async {
        await remoteDataSource.deactivateUser(channelId: event.channeId);
      },
    );

    on<ToggleMicEvent>(
      (event, emit) async {
        await remoteDataSource.toggleMic(event.enabled);
      },
    );

    on<ToggleCameraEvent>(
      (event, emit) async {
        await remoteDataSource.toggleCamera(event.enabled);
      },
    );
    on<MututeVideoCall>(
      (event, emit) async {
        await remoteDataSource.muteVideoCall(event.isMuted);
      },
    );

    on<JoinChannelEvent>((event, emit) async {
      await remoteDataSource.joinChannel(
        token: event.token,
        channelId: event.channel,
        uid: event.uid,
      );
      emit(ChannelJoined());
    });

    on<LeaveChannelEvent>((event, emit) async {
      await remoteDataSource.leaveChannel();
      emit(VideoCallInitial());
    });

    on<RemoteUserJoinedEvent>((event, emit) {
      emit(RemoteUserJoined(event.uid));
    });

    on<RemoteUserLeftEvent>((event, emit) {
      emit(RemoteUserLeft());
    });
  }

  @override
  Future<void> close() {
    _remoteSub?.cancel();
    return super.close();
  }
}
