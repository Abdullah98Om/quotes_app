import 'package:flutter/material.dart';
import 'package:quotes_app/core/theme/app_color.dart';
import 'package:quotes_app/core/widgets/my_app_bar.dart';
import 'package:quotes_app/view/quotes_page/widgets/add_new_quote_button_widget.dart';
import 'package:quotes_app/view/quotes_page/quote_card_widget.dart';

class QuotesPage extends StatelessWidget {
  const QuotesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: myAppBar(
        title: "Quotes",
        acts: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Icon(
              Icons.more_vert,
              color: AppColor.primaryColor,
              size: 25,
            ),
          ),
        ],
      ),
      floatingActionButton: AddNewQuoteButtonWidget(),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView.builder(
          itemCount: 10,
          itemBuilder: (context, index) {
            return QuoteCardWidget(index: index);
          },
        ),
      ),
    );
  }
}
