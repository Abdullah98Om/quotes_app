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
          const Padding(
            padding: EdgeInsets.only(right: 16),
            child: Icon(
              Icons.more_vert,
              color: AppColor.primaryColor,
              size: 25,
            ),
          ),
        ],
      ),
      floatingActionButton: const AddNewQuoteButtonWidget(),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: BlocBuilder<QuotesCubit, QuotesState>(
          builder: (context, state) {
            if (state is QuotesLoadedState) {
              return RefreshIndicator(
                onRefresh: () async {
                  context.read<QuotesCubit>().getAllQuotes();
                  // Wait for state update
                  await Future.delayed(const Duration(milliseconds: 500));
                },
                backgroundColor: AppColor.backgroundColor,
                color: AppColor.secondaryColor,
                child: state.quotes.isEmpty
                    ? _buildEmptyState()
                    : ListView.builder(
                        physics: const AlwaysScrollableScrollPhysics(),
                        itemCount: state.quotes.length,
                        itemBuilder: (context, index) {
                          return QuoteCardWidget(
                            img: (index % 2 == 0),
                            quote: state.quotes[index],
                          );
                        },
                      ),
              );
            }

            if (state is QuotesErrorState) {
              return _buildErrorState(context, state.error);
            }

            return loader();
          },
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return ListView(
      physics: const AlwaysScrollableScrollPhysics(),
      children: [
        const SizedBox(height: 100),
        Center(
          child: Column(
            children: [
              Icon(Icons.format_quote, size: 80, color: AppColor.grayColor),
              const SizedBox(height: 16),
              Text(
                'No quotes yet',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: AppColor.primaryColor,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Add your first inspiring quote!',
                style: TextStyle(fontSize: 16, color: AppColor.grayColor),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildErrorState(BuildContext context, String error) {
    return ListView(
      physics: const AlwaysScrollableScrollPhysics(),
      children: [
        const SizedBox(height: 100),
        Center(
          child: Column(
            children: [
              const Icon(Icons.error_outline, size: 80, color: Colors.red),
              const SizedBox(height: 16),
              Text(
                'Oops! Something went wrong',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: AppColor.primaryColor,
                ),
              ),
              const SizedBox(height: 8),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 32),
                child: Text(
                  error,
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 16, color: AppColor.grayColor),
                ),
              ),
              const SizedBox(height: 24),
              ElevatedButton.icon(
                onPressed: () {
                  context.read<QuotesCubit>().getAllQuotes();
                },
                icon: const Icon(Icons.refresh),
                label: const Text('Try Again'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColor.secondaryColor,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 12,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
