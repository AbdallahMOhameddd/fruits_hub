import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:fruits_hub/constants.dart';
import 'package:fruits_hub/core/services/shared_preferences_singleton.dart';
import 'package:fruits_hub/core/utilis/app_text_styles.dart';
import 'package:fruits_hub/core/utilis/constants.dart';
import 'package:fruits_hub/features/auth/presentation/views/login_view.dart';
class PageViewItem extends StatelessWidget {
  const PageViewItem({super.key, required this.image, required this.backgroundImage, required this.subTitle, required this.title,required this.isVisible});
final String image, backgroundImage ;
final String subTitle;
final Widget title ;
final bool isVisible  ;
  @override
  Widget build(BuildContext context) {
    return Column(children: [
      SizedBox(
        width: double.infinity,
        height: MediaQuery.of(context).size.height * 0.5,
        child: Stack(
          children: [
            Positioned.fill(

              child: SvgPicture.asset(
                      backgroundImage,
                fit: BoxFit.cover,
                width: double.infinity,
                height: MediaQuery.of(context).size.height * 0.5,
              ),
            ),
            Center(
              child: SvgPicture.asset(
                image,
                fit: BoxFit.cover,

                width: double.infinity,
                height: MediaQuery.of(context).size.height * 0.4,
              ),
            ),

         Visibility(
            visible: isVisible,
           child: GestureDetector(
             onTap: (){
               Prefs.setBool(KIsOnboardingViewSeen, true);
                Navigator.pushReplacementNamed(context, LoginView.routeName);
             },
             child: Padding(
               padding: const EdgeInsets.all( 16.0),
               child: Text("تخط",style: TextStyle(
                  fontSize: 13,
                 color: const Color(0xFF949D9E),
                  fontWeight: FontWeight.normal,

               ),),
             ),
           ),
         ), ],

        ),
      ),
      SizedBox(height: 64,),
      Padding(
        padding: const EdgeInsets.all(40.0),
        child: title,
      ) ,

      Padding(
        padding: const EdgeInsets.symmetric(horizontal: 37.0),
        child: Text(subTitle,
          style: TextStyles.semibold13.copyWith(
    color: const Color(0xFF4E5556)),textAlign: TextAlign.center,),
      )


    ],);
  }
}
