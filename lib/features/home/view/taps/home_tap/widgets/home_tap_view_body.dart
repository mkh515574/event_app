import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';

import '../../../../../../core/utils/app_assets.dart';
import '../../../../../../core/utils/app_route.dart';
import '../../../../../../core/utils/app_text_style.dart';
import '../../../../../../core/utils/widgets/event_view_item.dart';
import '../../../../controller/home_provider.dart';

class HomeTapViewBody extends StatelessWidget {
  final HomeProvider homeProvider ;
  const HomeTapViewBody({super.key, required this.homeProvider});

  @override
  Widget build(BuildContext context) {


    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Expanded(
      child: homeProvider.favoriteEvents.isEmpty
          ? Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            SvgPicture.asset(
              AppAssets.emptySvg,
              height: height * 0.4,
            ),
            SizedBox(height: height * 0.02),
            Text(
              "No Event Founded",
              style: AppTextStyle.bold20primaryLight.copyWith(
                fontSize: 26,
              ),
            ),
          ],
        ),
      )
          : ListView.separated(
        padding: EdgeInsets.zero,
        itemBuilder: (context, index) => Padding(
          padding: EdgeInsets.symmetric(horizontal: width * 0.03),
          child: GestureDetector(
            child: EventViewItem(
              model: homeProvider.favoriteEvents[index],
            ),
            onTap: () {
              Navigator.pushNamed(
                context,
                AppRoute.eventDetailsRouteName,
                arguments: homeProvider.favoriteEvents[index],
              );
            },
          ),
        ),
        separatorBuilder: (context, index) =>
            SizedBox(height: height * 0.02),
        itemCount: homeProvider.favoriteEvents.length,
      ),
    );
  }
}
