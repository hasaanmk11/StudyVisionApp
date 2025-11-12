import 'package:app/core/constants/app_colors.dart';
import 'package:flutter/material.dart';

Widget buildStartOptionCard(
  BuildContext context,
  String startOpt,
  DateTime? schedule,
  ValueNotifier<String> startOption,
  ValueNotifier<DateTime?> scheduledDateTime,
) {
  String _formatTime(DateTime dateTime) {
    int hour = dateTime.hour;
    final minute = dateTime.minute.toString().padLeft(2, '0');
    final period = hour >= 12 ? 'PM' : 'AM';
    if (hour > 12) hour -= 12;
    if (hour == 0) hour = 12;
    return '$hour:$minute $period';
  }

  return Row(
    children: [
      Expanded(
        child: GestureDetector(
          onTap: () {
            startOption.value = "Start Now";
            scheduledDateTime.value = null;
          },
          child: Container(
            margin: const EdgeInsets.only(right: 8),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: startOpt == "Start Now"
                  ? const Color(0xFF6755DE)
                  : const Color.fromARGB(255, 48, 29, 100),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.play_arrow, color: Colors.white),
                SizedBox(width: 8),
                Text(
                  "Start Now",
                  style: TextStyle(
                      color: Colors.white, fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),
        ),
      ),
      Expanded(
        child: GestureDetector(
          onTap: () async {
            startOption.value = "Schedule Later";
            DateTime? pickedDate = await showDatePicker(
                context: context,
                initialDate: DateTime.now(),
                firstDate: DateTime.now(),
                lastDate: DateTime.now().add(const Duration(days: 30)));
            if (pickedDate != null) {
              TimeOfDay? pickedTime = await showTimePicker(
                  context: context, initialTime: TimeOfDay.now());
              if (pickedTime != null) {
                scheduledDateTime.value = DateTime(
                  pickedDate.year,
                  pickedDate.month,
                  pickedDate.day,
                  pickedTime.hour,
                  pickedTime.minute,
                );
              }
            }
          },
          child: Container(
            margin: const EdgeInsets.only(left: 8),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: startOpt == "Schedule Later"
                  ? const Color(0xFF6755DE)
                  : AppColors.grey.withAlpha(80),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.schedule, color: AppColors.whiteColor, size: 20),
                    SizedBox(width: 8),
                    Text(
                      "Schedule",
                      style: TextStyle(
                          color: AppColors.whiteColor,
                          fontWeight: FontWeight.w500),
                    ),
                  ],
                ),
                if (startOpt == "Schedule Later" && schedule != null)
                  Padding(
                    padding: const EdgeInsets.only(top: 4.0),
                    child: Text(
                      "${schedule.month}/${schedule.day} ${_formatTime(schedule)}",
                      style: const TextStyle(
                          color: AppColors.whiteColor, fontSize: 10),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    ],
  );
}
