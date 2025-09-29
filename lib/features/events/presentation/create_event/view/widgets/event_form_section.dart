import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../../core/utils/widgets/custom_text_form_filed.dart';
import '../../../../../../l10n/app_localizations.dart';
import '../../viewModel/create_event_view_model.dart';

class EventFormSection extends StatelessWidget {
  final CreateEventViewModel viewModel;
  const EventFormSection({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {

    final appLocalizations = AppLocalizations.of(context)!;
    return Form(
      key: viewModel.formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            appLocalizations.edit_event,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          SizedBox(height: 16.h),
          CustomTextFormFiled(
            controller: viewModel.titleController,
            prefixIcon: Icons.edit_note_outlined,
            validator: (value) {
              if (value == null || value.isEmpty) {
                return appLocalizations.edit_event;
              }
              return null;
            },
            hintText: appLocalizations.edit_event,
          ),
          SizedBox(height: 16.h),
          Text(
            appLocalizations.description,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          SizedBox(height: 16.h),
          CustomTextFormFiled(
            controller: viewModel.descriptionController,
            maxLines: 4,
            validator: (value) {
              if (value == null || value.isEmpty) {
                return appLocalizations.description;
              }
              return null;
            },
            hintText: appLocalizations.description,
          ),
        ],
      ),
    );
  }
}
