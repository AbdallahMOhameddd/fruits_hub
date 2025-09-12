import 'package:flutter/material.dart';

import '../utilis/app_text_styles.dart';

class CustomTextFormField extends StatelessWidget {
   CustomTextFormField({super.key,required this.hintText, required this.textInputType, this.icon});
String hintText  ;
final Widget? icon ;
final TextInputType textInputType ;
  @override
  Widget build(BuildContext context) {
    return TextFormField(

      keyboardType: textInputType,
      decoration: InputDecoration(
        suffixIcon: icon,
        hintText: hintText,
        hintStyle: TextStyles.bold13.copyWith(color: Color(0XFF949D9E)),
filled: true,
fillColor: Color(0XFFF9FAFA),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(4.0),
          borderSide: BorderSide(width: 0.5,color: Color(0XFFE6E9EA),),
        ),
        focusedBorder:OutlineInputBorder(
            borderRadius: BorderRadius.circular(4.0),
            borderSide: BorderSide(width: 0.5,color: Color(0XFFE6E9EA),
            ),),
    enabledBorder:  OutlineInputBorder(
    borderRadius: BorderRadius.circular(4.0),
    borderSide: BorderSide(width: 0.5,color: Color(0XFFE6E9EA),),


    ),
    )  );
  }
}
