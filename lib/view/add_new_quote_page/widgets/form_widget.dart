import 'package:flutter/material.dart';
import 'package:quotes_app/core/widgets/my_text_feild.dart';

class FormWidget extends StatelessWidget {
  const FormWidget({
    super.key,
    required this.contentController,
    required this.authorController,
  });

  final TextEditingController contentController;
  final TextEditingController authorController;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        MyTextFormField(
          textEditingController: contentController,
          maxLines: 7,
          title: "Quote",
          hint: "Typing something inspiring...",
        ),
        const SizedBox(height: 32),
        MyTextFormField(
          textEditingController: authorController,
          icon: Icons.person,
          title: "Author",
          hint: "Who said this?",
        ),
      ],
    );
  }
}
