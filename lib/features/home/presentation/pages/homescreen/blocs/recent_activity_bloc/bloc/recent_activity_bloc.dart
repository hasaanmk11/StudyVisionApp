import 'dart:async';
import 'package:app/core/services/notification.dart';
import 'package:app/features/chat_screen/data/model/user_message_model.dart';
import 'package:app/features/home/domain/usecases/recent_activity_usecase.dart';
import 'package:app/features/home/presentation/pages/profilescreen/cubits/notification_cubit/cubit/notification_cubit.dart';
import 'package:bloc/bloc.dart';
import 'package:flutter/foundation.dart';

part 'recent_activity_event.dart';
part 'recent_activity_state.dart';

class RecentActivityBloc
    extends Bloc<RecentActivityEvent, RecentActivityState> {
  final GetRecentMessages getRecentMessages;
  final Set<String> _previousMessageIds = {};
  final NotificationCubit _notificationCubit = NotificationCubit();

  RecentActivityBloc(this.getRecentMessages) : super(RecentMessagesLoading()) {
    on<LoadRecentMessages>((event, emit) async {
      emit(RecentMessagesLoading());

      try {
        final stream = getRecentMessages(event.currentUserId);

        await emit.forEach<List<UserMessageModel>>(
          stream,
          onData: (messages) {
            _handleMessages(messages);
            return RecentMessagesLoaded(messages);
          },
          onError: (error, _) => RecentMessagesError(error.toString()),
        );
      } catch (e) {
        emit(RecentMessagesError(e.toString()));
      }
    });
  }

  
  Future<void> _handleMessages(List<UserMessageModel> messages) async {
    try {
      final isEnabled = await _notificationCubit.GetisNotificationEN();

      if (isEnabled) {
        for (final msg in messages) {
          if (!_previousMessageIds.contains(msg.docId)) {
            _previousMessageIds.add(msg.docId!);

            await NotificationService.showNotification(
              title: "New message from ${msg.name}",
              body: msg.message,
              payload: msg.senderId,
            );

            debugPrint("📢 Notification sent for new message: ${msg.docId}");
          }
        }
      } else {
        debugPrint("🔕 Notifications are disabled — skipping alerts.");
      }
    } catch (e) {
      debugPrint("⚠️ Error checking notifications: $e");
    }
  }
}
