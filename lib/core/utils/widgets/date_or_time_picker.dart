import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class DateOrTimePicker {
  static Future<String> showDatePickerView(BuildContext context) async {
    DateTime? selectedDate = await showDatePicker(
      context: context,
      firstDate: DateTime.now(),
      initialDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );

    if (selectedDate == null) return '';

    return DateFormat('dd/MM/yyyy').format(selectedDate);
  }

  static Future<String> showTimePickerView(BuildContext context) async {
    final selectedTime = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );

    if (selectedTime == null) return '';

    return selectedTime.format(context);
  }
}
