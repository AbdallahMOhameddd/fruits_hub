import 'package:flutter/material.dart';
import 'package:fruits_hub/constants.dart';
import 'package:fruits_hub/core/utilis/app_text_styles.dart';
import 'package:fruits_hub/core/utilis/constants.dart';
import 'package:fruits_hub/core/widgets/custom_button.dart';
import 'package:fruits_hub/core/widgets/custom_text_form_field.dart';
import 'package:fruits_hub/core/widgets/or_divider.dart';
import 'package:fruits_hub/features/auth/presentation/views/widgets/social_login_button.dart';

class LoginViewBody extends StatelessWidget {
  const LoginViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
        child: Padding(
      padding: const EdgeInsets.symmetric(horizontal: KHorizontalPadding),
      child: Column(
        children: [
          SizedBox(
            height: 24,
          ),
          CustomTextFormField(
            hintText: "البريد  الالكتروني",
            textInputType: TextInputType.emailAddress,
          ),
          SizedBox(
            height: 16,
          ),
          CustomTextFormField(
            hintText: "كلمة المرور",
            textInputType: TextInputType.visiblePassword,
            icon: Icon(
              Icons.remove_red_eye,
              color: Color(0XFFC9CECF),
            ),
          ),
          SizedBox(
            height: 16,
          ),
          Align(
            alignment: Alignment.centerLeft,
            child: Text(
              "نسيت كلمة المرور؟",
              style:
                  TextStyles.semibold13.copyWith(color:Color(0XFF2D9F5D)),
            ),
          ),
          SizedBox(
            height: 33,
          ),
          CustomButton(onPressed: (){}, text: "تسجيل دخول",),
          SizedBox(
            height: 33,
          ),
          Row(
          mainAxisAlignment: MainAxisAlignment.center,
            children: [
            Text("لا تمتلك حساب؟  ",style: TextStyles.semibold16.copyWith(color: Color(0XFF7C7C7C)),),
            Text("قم بانشاء حساب",style: TextStyles.semibold16.copyWith(color: AppColors.primaryColor),),
          ],),
          SizedBox(
            height: 33,
          ),
          OrDivider(),
          SizedBox(
            height: 16,
          ),
          SocialLoginButton(onPressed: () {  },icon:AppImages.googleIcon ,title:"تسجيل بواسطة جوجل" ,),
          SizedBox(
            height: 16,
          ),
          SocialLoginButton(onPressed: () {  },icon:AppImages.appleIcon ,title:"تسجيل بواسطة أبل" ,),
          SizedBox(
            height: 16,
          ),
          SocialLoginButton(onPressed: () {  },icon:AppImages.facebookIcon ,title:"تسجيل بواسطة فيسبوك" ,),

        ],
      ),
    ));
  }
}
