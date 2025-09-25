
import 'package:flutter/material.dart';

import 'package:provider/provider.dart';

import '../../../../auth/data/models/respose/user_dto.dart';
import '../../../controller/home_provider.dart';
import 'widgets/home_app_bar.dart';
import 'widgets/home_tap_view_body.dart';

class HomeTap extends StatelessWidget {
  final UserDto model;
  const HomeTap({super.key, required this.model});

  @override
  Widget build(BuildContext context) {
    var homeProvider = Provider.of<HomeProvider>(context);
    if (homeProvider.events.isEmpty) {
      homeProvider.getAllEvents();
    }

    var height = MediaQuery.of(context).size.height;

    return Column(
      children: [
        HomeAppBar(model: model, homeProvider: homeProvider),

        SizedBox(height: height * 0.02),
        HomeTapViewBody(homeProvider: homeProvider),
      ],
    );
  }
}
