import 'package:flutter/material.dart';
import 'package:quotes_app/core/routers/routers_name.dart';
import 'package:quotes_app/core/theme/app_color.dart';

class AddNewQuoteButtonWidget extends StatelessWidget {
  const AddNewQuoteButtonWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton(
      backgroundColor: AppColor.secondaryColor,
      child: Icon(Icons.add, size: 30, color: Colors.white),
      onPressed: () {
        Navigator.pushNamed(context, RoutesName.addNewQuotePage);
      },
    );
  }
}
