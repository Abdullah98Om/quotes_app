import 'package:flutter/material.dart';
import 'package:quotes_app/core/theme/app_color.dart';

AppBar myAppBar({
  required String title,
  bool center = true,
  List<Widget>? acts,
  Widget? leading,
  Color backgroundColor = Colors.white,
}) {
  return AppBar(
    surfaceTintColor: Colors.transparent, // لتجنب تغير لون عند عمل scroll
    centerTitle: center,
    foregroundColor: AppColor.primaryColor,
    backgroundColor: backgroundColor,
    actions: acts,
    leading: leading,
    elevation: 1,
    title: Text(
      title,
      style: TextStyle(
        color: AppColor.primaryColor,
        fontWeight: FontWeight.w700,
        fontSize: 24,
      ),
    ),
  );
}
