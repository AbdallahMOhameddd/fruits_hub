import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:fruits_hub/constants.dart';
import 'package:fruits_hub/core/utilis/constants.dart';
import 'package:fruits_hub/features/on_boarding/presentation/views/on_boarding_view.dart';

import '../../../../../core/services/shared_preferences_singleton.dart';
import '../../../../auth/presentation/views/login_view.dart';
class SplashViewBody extends StatefulWidget {
  const SplashViewBody({super.key});

  @override
  State<SplashViewBody> createState() => _SplashViewBodyState();
}

class _SplashViewBodyState extends State<SplashViewBody> {
  @override
  @override
  void initState() {
   excuteNavigation();
    super.initState();
  }
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
        Row(
          children: [
            SvgPicture.asset(AppImages.plant),
          ],
        ),
        Center(child: SvgPicture.asset(AppImages.logo)),
        SvgPicture.asset(AppImages.bottom,fit: BoxFit.fitWidth,),
        ],
      ),
    );

  }
  void excuteNavigation() {
    bool isOnboardingViewSeen = Prefs.getBool(KIsOnboardingViewSeen) ?? false ;
    Future.delayed(const Duration(seconds:4), () {
      if(isOnboardingViewSeen){
        Navigator.pushReplacementNamed(context, LoginView.routeName) ;}
       else {
        Navigator.pushReplacementNamed(context ,OnBoardingView.routeName);
      }
      }

    );
  }
}


