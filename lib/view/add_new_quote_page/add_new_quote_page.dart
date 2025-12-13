import 'package:flutter/material.dart';
import 'package:quotes_app/core/theme/app_color.dart';
import 'package:quotes_app/core/widgets/my_app_bar.dart';
import 'package:quotes_app/core/widgets/my_buttont.dart';
import 'package:quotes_app/core/widgets/my_text_feild.dart';

class AddNewQuotePage extends StatelessWidget {
  const AddNewQuotePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: myAppBar(
        title: "New Quote",
        acts: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Text(
              "Save",
              style: TextStyle(
                color: AppColor.secondryColor,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
        leading: InkWell(
          onTap: () {
            Navigator.pop(context);
          },

          child: Icon(Icons.close, color: AppColor.primaryColor),
        ),
        backgroundColor: Colors.transparent,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            UpperPartWidget(),

            MyTextFormField(
              maxLines: 7,
              title: "Quote",
              hint: "Typing something inspiring...",
            ),
            SizedBox(height: 32),
            MyTextFormField(
              icon: Icons.person,
              title: "Author",
              hint: "Who said this?",
            ),
            Spacer(),
            MyButtont(name: "Save Quote", icon: Icons.save),
            SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}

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
