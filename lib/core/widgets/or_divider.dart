import 'package:flutter/material.dart';
import 'package:fruits_hub/core/utilis/app_text_styles.dart';

class OrDivider extends StatelessWidget {
  const OrDivider({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Divider(
            color: Color(0XFFDDDFDF),
            thickness: 1,
          ),
        ),
        SizedBox(width: 16,),
        Text("أو", style: TextStyles.semibold16,),
        SizedBox(width: 16,),
       Expanded(
          child: Divider(
            color: Color(0XFFDDDFDF),
            thickness: 1,
          ),
        ),

   //


      ],
    );
  }
}
