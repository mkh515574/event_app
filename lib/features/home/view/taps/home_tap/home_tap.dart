
import 'package:flutter/material.dart';

import 'package:provider/provider.dart';

import '../../../../auth/domain/entities/response/user.dart';
import '../../../controller/home_provider.dart';
import 'widgets/home_app_bar.dart';
import 'widgets/home_tap_view_body.dart';

class HomeTap extends StatelessWidget {
  final User model = User(createdAt: '', name: '', email: ''

  );
  HomeTap({super.key});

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
