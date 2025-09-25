import 'package:event_app/core/utils/app_colors.dart';
import 'package:event_app/core/utils/app_text_style.dart';

import 'package:event_app/features/onBoarding/view/widgets/toggle_switch.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';

import '../../../../../../core/providers/app_language_provider.dart';
import '../../../../../../core/utils/app_assets.dart';
import '../../../../../../core/utils/app_route.dart';
import '../../../../../../core/utils/widgets/custom_button.dart';
import '../../../../../../l10n/app_localizations.dart';
import '../../../../../core/utils/widgets/flutter_toast.dart';
import '../viewModel/login_cubit.dart';
import '../viewModel/login_state.dart';
import 'widgets/login_form.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    var appLocalizations = AppLocalizations.of(context)!;
    var appLanguageProvider = Provider.of<AppLanguageProvider>(context);

    bool isEnglish = appLanguageProvider.locale.languageCode == 'en';

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: width * 0.04,
            vertical: height * 0.02,
          ),
          child: SingleChildScrollView(
            child: Column(
              children: [
                Image.asset(
                  AppAssets.logo,
                  width: width * 0.35,
                  height: height * 0.2,
                ),
                SizedBox(height: height * 0.02),

                LoginForm(),

                SizedBox(height: height * 0.02),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      appLocalizations.dont_have_account,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    TextButton(
                      onPressed: () {
                        Navigator.pushNamed(
                          context,
                          AppRoute.registerRouteName,
                        );
                      },
                      child: Text(
                        appLocalizations.create_account,
                        style: AppTextStyle.bold20primaryLight.copyWith(
                          fontSize: 16,
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: height * 0.02),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Expanded(
                      child: Divider(
                        color: AppColors.primaryLightColor,
                        endIndent: width * 0.04,
                        indent: width * 0.07,
                        thickness: 1,
                      ),
                    ),
                    Text(
                      appLocalizations.or,
                      style: AppTextStyle.bold20primaryLight,
                    ),
                    Expanded(
                      child: Divider(
                        color: AppColors.primaryLightColor,
                        endIndent: width * 0.07,
                        indent: width * 0.04,
                        thickness: 1,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: height * 0.02),
                BlocConsumer<LoginCubit, LoginState>(
                  listener: (context, state) {
                    if (state is LoginWithGoogleFailure) {
                      ToastMessage.toastMsg(
                        state.errorMessage,
                        AppColors.redColor,
                        AppColors.whiteColor,
                      );
                    }
                    if (state is LoginWithGoogleSuccess) {
                      Navigator.pushReplacementNamed(context, AppRoute.homeRouteName);
                    }},
                  builder: (context, state) {
                    if (state is LoginWithGoogleLoading) {
                      return Center(child: CircularProgressIndicator());
                    } else {
                      return   CustomButton(
                        backgroundColor: Theme.of(context).canvasColor,
                        onPressed: () {

                          LoginCubit.get(context).loginWithGoogle();
                        },
                        hasIcons: true,
                        widget: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            SvgPicture.asset(AppAssets.googleIcon),
                            SizedBox(width: width * 0.02),
                            Text(
                              appLocalizations.google,
                              style: AppTextStyle.medium20primaryLight,
                            ),
                          ],
                        ),
                      );
                    }
                  },
                ),

            
                SizedBox(height: height * 0.02),
                ToggleSwitch(
                  isSelected: isEnglish,
                  imagePathLeft: AppAssets.enLogo,
                  imagePathRight: AppAssets.egLogo,
                  onTapLeft: () {
                    if (!isEnglish) appLanguageProvider.changeLanguage("en");
                  },
                  onTapRight: () {
                    if (isEnglish) appLanguageProvider.changeLanguage("ar");
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
