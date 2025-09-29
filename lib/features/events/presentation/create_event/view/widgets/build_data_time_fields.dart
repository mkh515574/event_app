import 'package:event_app/core/utils/widgets/date_or_time_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../../l10n/app_localizations.dart';
import 'date_or_time_view_item.dart';

class BuildDataTimeFields extends StatelessWidget {
  final String formattedDate;
  final String formattedTime;
  final bool isFormSubmitted;

  /// ✅ Callbacks عشان الأب يعرف القيم الجديدة
  final ValueChanged<String> onDateSelected;
  final ValueChanged<String> onTimeSelected;

  const BuildDataTimeFields({
    super.key,
    required this.formattedDate,
    required this.formattedTime,
    required this.isFormSubmitted,
    required this.onDateSelected,
    required this.onTimeSelected,
  });

  @override
  Widget build(BuildContext context) {
    final appLocalizations = AppLocalizations.of(context)!;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        DateOrTimeViewItem(
          label: formattedDate.isEmpty
              ? appLocalizations.edit_event
              : formattedDate,
          icon: Icons.calendar_today_outlined,
          title: appLocalizations.edit_event,
          isEmpty: isFormSubmitted && formattedDate.isEmpty,
          error: appLocalizations.please_enter_a_valid_email,
          onPressed: () async {
            final date = await DateOrTimePicker.showDatePickerView(context);
            if (date.isNotEmpty) {
              onDateSelected(date); // ✅ التحديث يروح للأب
            }
          },
        ),
        SizedBox(height: 16.h),
        DateOrTimeViewItem(
          label: formattedTime.isEmpty
              ? appLocalizations.edit_event
              : formattedTime,
          icon: Icons.access_time_outlined,
          title: appLocalizations.edit_event,
          isEmpty: isFormSubmitted && formattedTime.isEmpty,
          error: appLocalizations.edit_event,
          onPressed: () async {
            final time = await DateOrTimePicker.showTimePickerView(context);
            if (time.isNotEmpty) {
              onTimeSelected(time); // ✅ التحديث يروح للأب
            }
          },
        ),
      ],
    );
  }
}
