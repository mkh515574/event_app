import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../../../core/utils/app_assets.dart';
import '../../../../../../core/utils/app_colors.dart';
import '../../../../../../core/utils/app_text_style.dart';
import '../../../../../../core/utils/widgets/custom_button.dart';

class BuildLocationText extends StatelessWidget {
  const BuildLocationText({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [

        Text("Location", style: Theme.of(context).textTheme.bodyMedium),
        SizedBox(height:  16.h),

        CustomButton(
          onPressed: () {
            // todo: Implement location selection
          },
          hasIcons: true,
          widget: Row(
            children: [
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: 24.w,
                  vertical: 16.h,
                ),
                decoration: BoxDecoration(
                  color: AppColors.primaryLightColor,
                  borderRadius: BorderRadius.circular(5),
                ),
                child: SvgPicture.asset(AppAssets.vector),
              ),
              SizedBox(width: 24.w),
              Text(
                "Choose Event Location",
                style: AppTextStyle.medium20primaryLight.copyWith(
                  fontSize: 16,
                ),
              ),
              Spacer(),
              Icon(
                Icons.arrow_forward_ios,
                color: AppColors.primaryLightColor,
              ),
            ],
          ),
          backgroundColor: Theme.of(context).canvasColor,
        ),
      ],
    );
  }
}
