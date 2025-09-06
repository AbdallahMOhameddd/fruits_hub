import 'package:flutter/material.dart';
import 'package:fruits_hub/core/utilis/constants.dart';

class CustomButton extends StatelessWidget {
  const CustomButton({super.key, required this.onPressed, required this.text});
final VoidCallback onPressed;
final String text;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 54,
      width: double.infinity,
      child: TextButton(onPressed:onPressed ,child:Text(text,style: TextStyle(
        color: Colors.white,
        fontSize: 16,
        fontWeight: FontWeight.bold
      ),) ,
      style:  TextButton.styleFrom(
        backgroundColor: AppColors.primaryColor,
          shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(16),
      ),
      ),),
    );
  }
}
