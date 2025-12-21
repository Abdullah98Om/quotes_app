import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:quotes_app/data/model/quote_model.dart';
import 'package:quotes_app/data/services/quotes_service.dart';

part 'add_quote_state.dart';

class AddQuoteCubit extends Cubit<AddQuoteState> {
  final QuotesService _quotesService;
  AddQuoteCubit(this._quotesService) : super(AddQuoteInitialState());

  void craeteNewQuote({required String content, required String author}) async {
    final trimmedContent = content.trim();
    final trimmedAuthor = author.trim();

    if (trimmedContent.isEmpty) {
      emit(const AddQuoteErrorState(error: 'Quote content cannot be empty'));
      return;
    }

    if (trimmedAuthor.isEmpty) {
      emit(const AddQuoteErrorState(error: 'Author name cannot be empty'));
      return;
    }
    final quote = QuoteModel(content: trimmedContent, author: trimmedAuthor);
    emit(AddQuoteLoadingState());
    final response = await _quotesService.createNewQuote(quote);

    return response.fold(
      (error) {
        emit(AddQuoteErrorState(error: error.message));
      },
      (newQuote) {
        emit(AddQuoteLoadedState(quote: newQuote));
      },
    );
  }
}
