import 'package:app/features/chat_screen/data/model/user_message_model.dart';
import 'package:bloc/bloc.dart';
import 'package:intl/intl.dart';
import 'package:meta/meta.dart';

part 'show_date_state.dart';

class ShowDateCubit extends Cubit<ShowDateState> {
  ShowDateCubit() : super(ShowDateInitial());

  bool shouldShowDateHeader(List<UserMessageModel> messages, int index) {
    final currentDate = _getDayOnly(messages[index].time);
    if (index == 0) return true;

    final prevDate = _getDayOnly(messages[index - 1].time);
    return currentDate != prevDate;
  }

  String getDateLabel(DateTime dateTime) {
    final now = DateTime.now();
    final today = _getDayOnly(now);
    final yesterday = today.subtract(const Duration(days: 1));

    final messageDate = _getDayOnly(dateTime);

    if (messageDate == today) return "Today";
    if (messageDate == yesterday) return "Yesterday";

    return DateFormat('MMM d, yyyy').format(messageDate);
  }

  DateTime _getDayOnly(DateTime dateTime) =>
      DateTime(dateTime.year, dateTime.month, dateTime.day);
}
