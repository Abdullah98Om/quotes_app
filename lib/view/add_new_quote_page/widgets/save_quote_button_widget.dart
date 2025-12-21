import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:quotes_app/core/widgets/loader.dart';
import 'package:quotes_app/core/widgets/my_buttont.dart';
import 'package:quotes_app/viewmodel/add_quote_view_model/add_quote_cubit.dart';
import 'package:quotes_app/viewmodel/quotes_view_model/quotes_cubit.dart';

class SaveQuoteButtonWidget extends StatelessWidget {
  const SaveQuoteButtonWidget({
    super.key,
    required this.contentController,
    required this.authorController,
  });

  final TextEditingController contentController;
  final TextEditingController authorController;

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AddQuoteCubit, AddQuoteState>(
      listener: (context, state) {
        if (state is AddQuoteErrorState) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Row(
                children: [
                  const Icon(Icons.error_outline, color: Colors.white),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      state.error,
                      style: const TextStyle(fontSize: 16, color: Colors.white),
                    ),
                  ),
                ],
              ),
              backgroundColor: Colors.red,
              behavior: SnackBarBehavior.floating,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              duration: const Duration(seconds: 3),
            ),
          );
        } else if (state is AddQuoteLoadedState) {
          context.read<QuotesCubit>().addNewQuote(state.quote);
          Navigator.of(context).pop();
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Row(
                children: const [
                  Icon(Icons.check_circle, color: Colors.white),
                  SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'Quote created successfully!',
                      style: TextStyle(fontSize: 16, color: Colors.white),
                    ),
                  ),
                ],
              ),
              backgroundColor: Colors.green,
              behavior: SnackBarBehavior.floating,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              duration: const Duration(seconds: 2),
            ),
          );
        }
      },
      builder: (context, state) {
        return state is AddQuoteLoadingState
            ? loader()
            : MyButtont(
                name: "Save Quote",
                icon: Icons.save,
                onTap: () {
                  context.read<AddQuoteCubit>().craeteNewQuote(
                    content: contentController.text,
                    author: authorController.text,
                  );
                },
              );
      },
    );
  }
}
