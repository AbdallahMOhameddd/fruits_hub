import 'package:flutter/material.dart';
import 'package:fruits_hub/core/utilis/app_text_styles.dart';
import 'package:fruits_hub/core/utilis/constants.dart';
import 'package:fruits_hub/features/on_boarding/presentation/views/widgets/page_view_item.dart';

class OnBoardingPageView extends StatelessWidget {
  const OnBoardingPageView({super.key,required this.pageController});
final PageController pageController ;
  @override
  Widget build(BuildContext context) {
    return PageView(
      controller: pageController,
      children: [
        PageViewItem(
          isVisible: true,
            image: AppImages.onBoarding1,
            backgroundImage: AppImages.onBoardingBG1,
            subTitle: "اكتشف تجربة تسوق فريدة مع FruitHUB. استكشف مجموعتنا الواسعة من الفواكه الطازجة الممتازة واحصل على أفضل العروض والجودة العالية."
   ,         title: Row(mainAxisAlignment: MainAxisAlignment.center,
children: [
  Text("مرحبا بك في ",style: TextStyles.bold23,),
  Text(" HUB",style: TextStyles.bold23.copyWith(color: AppColors.secondaryColor),),
  Text("Fruit ",style: TextStyles.bold23.copyWith(color: AppColors.primaryColor)),


],
        )),
        PageViewItem(
            isVisible:false,
            image: AppImages.onBoarding2,
            backgroundImage: AppImages.onBoardingBG2,
            subTitle: "نقدم لك أفضل الفواكه المختارة بعناية. اطلع على التفاصيل والصور والتقييمات لتتأكد من اختيار الفاكهة المثالية"
            ,         title: Row(mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("ابحث وتسوق ",style: TextStyles.bold23,),
          ],
        ))

      ],
    );
  }
}
