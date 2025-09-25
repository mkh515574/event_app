import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:event_app/features/auth/presentation/register/viewModel/register_view_model.dart';

import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'core/config/di/di.dart';
import 'core/providers/app_language_provider.dart';
import 'core/services/shared_prefs.dart';
import 'core/utils/app_theme.dart';
import 'core/utils/app_route.dart';

import 'features/auth/presentation/login/viewModel/login_cubit.dart';
import 'features/home/controller/home_provider.dart';

import 'firebase_options.dart';
import 'l10n/app_localizations.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  configureDependencies();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await FirebaseFirestore.instance.disableNetwork();

  await FirebaseFirestore.instance.enableNetwork();
  final prefs = await SharedPreferences.getInstance();
  final hasSeenOnBoarding =
      prefs.getBool(SharedPrefsKeys.onBoardingCompleted) ?? false;
  final language = await getLanguage();
  final themeMode = await getThemeMode();

  final appLanguageProvider = AppLanguageProvider();
  await appLanguageProvider.init(language: language, themeMode: themeMode);

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => appLanguageProvider),
        ChangeNotifierProvider(create: (context) => HomeProvider()),
      ],
      child: MyApp(showOnBoarding: !hasSeenOnBoarding),
    ),
  );
}

class MyApp extends StatelessWidget {
  final bool showOnBoarding;

  const MyApp({super.key, required this.showOnBoarding});

  @override
  Widget build(BuildContext context) {
    final appLanguageProvider = Provider.of<AppLanguageProvider>(context);

    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return  MultiBlocProvider(
          providers: [
            BlocProvider(create: (context) => getIt<LoginCubit>(),),
            BlocProvider(create: (context) => getIt<RegisterViewModel>(),),
          ],
          child: MaterialApp(
            theme: AppTheme.lightTheme,
            darkTheme: AppTheme.darkTheme,
            themeMode: appLanguageProvider.themeMode,
            debugShowCheckedModeBanner: false,
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            locale: appLanguageProvider.locale,
            initialRoute: AppRoute.loginRouteName,

            // initialRoute: showOnBoarding
            //     ? AppRoute.onBoardingPersonalizeRouteName
            //     : (FirebaseAuth.instance.currentUser != null
            //     ? AppRoute.homeRouteName
            //     : AppRoute.loginRouteName),
            //
            routes: AppRoute.routes,

          )
        );
      },
    );

  }
}
