import 'package:event_app/core/utils/app_text_style.dart';
import 'package:event_app/features/auth/presentation/register/view/widgets/register_form.dart';

import 'package:event_app/features/onBoarding/view/widgets/toggle_switch.dart';
import 'package:flutter/material.dart';

import 'package:provider/provider.dart';

import '../../../../../core/providers/app_language_provider.dart';
import '../../../../../core/utils/app_assets.dart';
import '../../../../../core/utils/app_route.dart';
import '../../../../../l10n/app_localizations.dart';





class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {


  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    var appLocalizations = AppLocalizations.of(context)!;
    var appLanguageProvider = Provider.of<AppLanguageProvider>(context);

    bool isEnglish = appLanguageProvider.locale.languageCode == 'en';

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text(appLocalizations.register),
        centerTitle: true,
      ),
      body: Padding(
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


                      RegisterForm(),

                      SizedBox(height: height * 0.02),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            appLocalizations.already_have_account,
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
                              appLocalizations.login,
                              style: AppTextStyle.bold20primaryLight.copyWith(
                                fontSize: 16,
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: height * 0.01),

                      ToggleSwitch(
                        isSelected: isEnglish,
                        imagePathLeft: AppAssets.enLogo,
                        imagePathRight: AppAssets.egLogo,
                        onTapLeft: () {
                          if (!isEnglish)
                            appLanguageProvider.changeLanguage("en");
                        },
                        onTapRight: () {
                          if (isEnglish)
                            appLanguageProvider.changeLanguage("ar");
                        },
                      ),
                      SizedBox(height: height * 0.02),
                    ],
                  ),
                ),
              ),

          );}
}

