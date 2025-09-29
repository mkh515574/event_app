import 'package:event_app/core/config/di/di.dart';
import 'package:event_app/core/utils/app_colors.dart';
import 'package:event_app/core/utils/widgets/custom_button.dart';
import 'package:event_app/core/utils/widgets/flutter_toast.dart';
import 'package:event_app/features/events/presentation/create_event/view/widgets/build_data_time_fields.dart';
import 'package:event_app/features/events/presentation/create_event/view/widgets/build_location_text.dart';
import 'package:event_app/features/events/presentation/create_event/view/widgets/event_form_section.dart';
import 'package:event_app/features/events/presentation/create_event/viewModel/create_event_view_model.dart';
import 'package:event_app/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import '../../../../../core/providers/app_language_provider.dart';
import '../../../../../core/utils/app_text_style.dart';
import '../../../../../core/utils/events_assets.dart';
import '../../../../home/view/widgets/tap_view_item.dart';
import '../viewModel/create_event_states.dart';

class CreateEventScreen extends StatefulWidget {
  const CreateEventScreen({super.key});

  @override
  State<CreateEventScreen> createState() => _CreateEventScreenState();
}

class _CreateEventScreenState extends State<CreateEventScreen> {
  CreateEventViewModel viewModel = getIt<CreateEventViewModel>();
  late double width;
  late double height;
  late bool isDark;

  @override
  void initState() {
    super.initState();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    final appLocalizations = AppLocalizations.of(context)!;
    viewModel.categories = [
      {appLocalizations.sports: Icons.directions_bike},
      {appLocalizations.gaming: Icons.videogame_asset},
      {appLocalizations.work_shop: Icons.build},
      {appLocalizations.meeting: Icons.meeting_room},
      {appLocalizations.holiday: Icons.beach_access},
      {appLocalizations.birthday: Icons.cake},
      {appLocalizations.eating: Icons.restaurant},
      {appLocalizations.book_club: Icons.book},
      {appLocalizations.exhibition: Icons.museum},
    ];
  }

  Widget _buildEventHeader() {
    final appLanguageProvider = Provider.of<AppLanguageProvider>(context);
    final themeMode = appLanguageProvider.isDark();
    final String imageUrl = EventAssets.getImage(
      viewModel.categories[viewModel.selectedIndex].keys.first,
      themeMode,
    );

    return Column(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: Image.asset(
            imageUrl,
            height: height * 0.25,
            width: double.infinity,
            fit: BoxFit.fill,
          ),
        ),
        SizedBox(height: height * 0.02),
        SizedBox(
          height: height * 0.047,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: viewModel.categories.length,
            itemBuilder: (context, index) {
              final isSelected = viewModel.selectedIndex == index;
              final isDark = themeMode;

              return GestureDetector(
                onTap: () {
                  setState(() {
                    viewModel.selectedIndex = index;
                  });
                },
                child: TapViewItem(
                  borderColor: isSelected
                      ? (isDark
                            ? AppColors.backgroundDarkColor
                            : AppColors.primaryLightColor)
                      : AppColors.primaryLightColor,
                  iconColor: isSelected
                      ? (isDark
                            ? AppColors.backgroundDarkColor
                            : AppColors.backgroundLightColor)
                      : AppColors.primaryLightColor,
                  backgroundColor: isSelected
                      ? AppColors.primaryLightColor
                      : (isDark
                            ? AppColors.backgroundDarkColor
                            : AppColors.whiteColor),
                  label: viewModel.categories[index].keys.first,
                  icon: viewModel.categories[index].values.first,
                  isSelected: isSelected,
                ),
              );
            },
            separatorBuilder: (context, index) => const SizedBox(width: 10),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    width = MediaQuery.of(context).size.width;
    height = MediaQuery.of(context).size.height;
    isDark = Provider.of<AppLanguageProvider>(context).isDark();
    final appLocalizations = AppLocalizations.of(context)!;

    return BlocListener<CreateEventViewModel, CreateEventStates>(
      bloc: viewModel,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          title: Text(
            appLocalizations.create_event,
            style: AppTextStyle.bold20primaryLight,
          ),
          centerTitle: true,
          leading: IconButton(
            onPressed: () {
              Navigator.pop(context);
            },
            icon: const Icon(
              Icons.arrow_back,
              color: AppColors.primaryLightColor,
            ),
          ),
        ),
        body: Padding(
          padding: EdgeInsets.symmetric(horizontal: width * 0.03),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _buildEventHeader(),
                SizedBox(height: height * 0.02),
                EventFormSection(viewModel: viewModel),
                SizedBox(height: height * 0.02),
                BuildDataTimeFields(
                  formattedDate: viewModel.formattedDate,
                  formattedTime: viewModel.formattedTime,
                  isFormSubmitted: viewModel.isFormSubmitted,
                  onDateSelected: (date) {
                    setState(() {
                      viewModel.formattedDate = date;
                    });
                  },
                  onTimeSelected: (time) {
                    setState(() {
                      viewModel.formattedTime = time;
                    });
                  },
                ),
                SizedBox(height: 16.h),
                const BuildLocationText(),
                SizedBox(height: 16.h),
                BlocBuilder<CreateEventViewModel, CreateEventStates>(
                  bloc: viewModel,
                  builder: (context, state) {
                    if (state is CreateEventLoading) {
                      return const CircularProgressIndicator();
                    } else if (state is CreateEventFailure) {
                      ToastMessage.toastMsg(
                        state.errorMessage,
                        AppColors.redColor,
                        AppColors.whiteColor,
                      );
                      return CustomButton(
                        onPressed: viewModel.addEvent,
                        title: appLocalizations.edit_event,
                      );
                    } else {
                      return CustomButton(
                        onPressed: viewModel.addEvent,
                        title: appLocalizations.edit_event,
                      );
                    }
                  },
                ),
                SizedBox(height: height * 0.03),
              ],
            ),
          ),
        ),
      ),
      listener: (context, state) {
        if (state is CreateEventFailure) {
          ToastMessage.toastMsg(
            state.errorMessage,
            AppColors.redColor,
            AppColors.whiteColor,
          );
        }
        if (state is CreateEventSuccess) {
          ToastMessage.toastMsg(
            state.uid,
            AppColors.primaryLightColor,
            AppColors.whiteColor,
          );
          viewModel.resetForm();
          Navigator.pop(context);
        }
      },
    );
  }
}
