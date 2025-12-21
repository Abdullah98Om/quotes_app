import 'package:equatable/equatable.dart';
import 'package:quotes_app/data/model/quote_model.dart';
import 'package:quotes_app/data/services/quotes_service.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
part 'quotes_state.dart';

class QuotesCubit extends Cubit<QuotesState> {
  final QuotesService _quotesService;
  QuotesCubit(this._quotesService) : super(QuotesInitialState()) {
    getAllQuotes();
  }

  void getAllQuotes() async {
    emit(QuotesLoadingState());
    final response = await _quotesService.getAllQuotes();
    response.fold(
      (error) {
        emit(QuotesErrorState(error: error.message));
      },
      (list) {
        emit(QuotesLoadedState(quotes: list));
      },
    );
  }

  void addNewQuote(QuoteModel quote) {
    if (state is QuotesLoadedState) {
      final currentState = state as QuotesLoadedState;
      emit(QuotesLoadedState(quotes: [quote, ...currentState.quotes]));
    }
  }
}
