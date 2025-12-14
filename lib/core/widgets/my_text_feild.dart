import 'package:flutter/material.dart';
import 'package:quotes_app/core/theme/app_color.dart';

class MyTextFormField extends StatelessWidget {
  const MyTextFormField({
    super.key,
    this.hint,
    this.textDirection = TextDirection.ltr,
    this.icon,
    this.maxLines,
    this.title,
    this.textEditingController,
  });

  final String? hint, title;
  final TextDirection textDirection;
  final IconData? icon;
  final int? maxLines;
  final TextEditingController? textEditingController;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (title != null)
          Text(
            title!,
            style: TextStyle(
              color: AppColor.primaryColor,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
        if (title != null) SizedBox(height: 8),
        Container(
          alignment: Alignment.center,
          height: maxLines != null ? null : 56,
          padding: EdgeInsets.symmetric(horizontal: 16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            color: AppColor.cardColor,
            border: Border.all(
              color: AppColor.grayColor.withValues(alpha: 0.3),
            ),
          ),
          child: TextFormField(
            cursorColor: Theme.of(context).colorScheme.secondary,
            textDirection: textDirection,
            controller: textEditingController,
            maxLines: maxLines,
            style: TextStyle(
              decoration: TextDecoration.none,
              color: AppColor.primaryColor,
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
            decoration: InputDecoration(
              prefixIcon: icon != null
                  ? Icon(icon, size: 30, color: AppColor.grayColor)
                  : null,
              counterStyle: TextStyle(
                color: Theme.of(context).colorScheme.surface,
              ),
              hintText: hint,
              border: InputBorder.none, // إلغاء الخط السفلي
              enabledBorder: InputBorder.none, // إلغاء الحدود عند التمكين
              focusedBorder: InputBorder.none, // إلغاء الحدود عند التركيز
              errorBorder: InputBorder.none, // إلغاء الحدود عند الخطأ
              disabledBorder: InputBorder.none,
              focusedErrorBorder: InputBorder.none,
              hintStyle: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w400,
                color: AppColor.grayColor,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
