import 'package:flutter/material.dart';


import '../../features/auth/presentation/forget password/forgot_password_screen.dart';
import '../../features/auth/presentation/login/view/login_screen.dart';
import '../../features/auth/presentation/register/view/register_screen.dart';
import '../../features/events/presentation/create_event/view/create_event_screen.dart';
import '../../features/events/presentation/edit_event/edit_event_screen.dart';
import '../../features/events/presentation/event_details/event_details_screen.dart';
import '../../features/home/view/home_screen.dart';
import '../../features/onBoarding/view/on_boarding_personalize.dart';
import '../../features/onBoarding/view/on_boarding_screen.dart';

class AppRoute{
  static const String homeRouteName = "HomeScreen";
  static const String onBoardingRouteName = "OnBoardingScreen";
  static const String onBoardingPersonalizeRouteName = "SplashScreen";
  static const String loginRouteName = "LoginScreen";
  static const String registerRouteName = "RegisterScreen";
  static const String forgotPasswordRouteName = "ForgotPasswordScreen";
  static const String createEventRouteName = "CreateEventScreen";
  static const String eventDetailsRouteName = "EventDetailsScreen";
  static const String editEventRouteName = "editEventScreen";


  static Map<String, Widget Function(BuildContext)> routes = {
    AppRoute.homeRouteName: (context) => HomeScreen(),
    AppRoute.onBoardingRouteName: (context) => const OnBoardingScreen(),
    AppRoute.onBoardingPersonalizeRouteName: (context) =>
    const OnBoardingPersonalize(),
    AppRoute.loginRouteName: (context) => LoginScreen(),
    AppRoute.registerRouteName: (context) => RegisterScreen(),
    AppRoute.forgotPasswordRouteName: (context) => ForgotPasswordScreen(),
    AppRoute.createEventRouteName: (context) => CreateEventScreen(),
    AppRoute.eventDetailsRouteName: (context) => EventDetailsScreen(),

    AppRoute.editEventRouteName: (context) => EditEventScreen(),
  };

}