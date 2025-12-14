import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:quotes_app/core/theme/app_color.dart';
import 'package:quotes_app/core/widgets/loader.dart';
import 'package:quotes_app/core/widgets/my_app_bar.dart';
import 'package:quotes_app/view/quotes_page/widgets/add_new_quote_button_widget.dart';
import 'package:quotes_app/view/quotes_page/widgets/quote_card_widget.dart';
import 'package:quotes_app/viewmodel/quotes_view_model/quotes_cubit.dart';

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
        child: BlocBuilder<QuotesCubit, QuotesState>(
          builder: (context, state) {
            return state is QuotesLoadedState
                ? ListView.builder(
                    itemCount: state.quotes.length,
                    itemBuilder: (context, index) {
                      return QuoteCardWidget(
                        img: (index % 2 == 0),
                        quote: state.quotes[index],
                      );
                    },
                  )
                : loader();
          },
        ),
      ),
    );
  }
}
