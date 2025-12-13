import 'package:flutter/material.dart';
import 'package:quotes_app/core/theme/app_color.dart';
import 'package:quotes_app/core/widgets/my_app_bar.dart';
import 'package:quotes_app/core/widgets/my_buttont.dart';
import 'package:quotes_app/core/widgets/my_text_feild.dart';
import 'package:quotes_app/view/add_new_quote_page/widgets/upper_part_widget.dart';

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
