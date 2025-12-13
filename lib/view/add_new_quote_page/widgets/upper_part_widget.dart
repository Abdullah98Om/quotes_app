import 'package:flutter/material.dart';
import 'package:quotes_app/core/theme/app_color.dart';

class UpperPartWidget extends StatelessWidget {
  const UpperPartWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          "Share some wisdom",
          style: TextStyle(
            color: AppColor.primaryColor,
            fontSize: 34,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          "Contribute to the daily inspiration feed.",
          style: TextStyle(
            color: AppColor.grayColor,
            fontSize: 16,
            fontWeight: FontWeight.w400,
          ),
        ),

        SizedBox(height: 20),
      ],
    );
  }
}
