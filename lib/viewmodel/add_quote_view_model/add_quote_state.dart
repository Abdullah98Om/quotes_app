part of 'add_quote_cubit.dart';

sealed class AddQuoteState extends Equatable {
  const AddQuoteState();

  @override
  List<Object> get props => [];
}

final class AddQuoteInitialState extends AddQuoteState {}

final class AddQuoteLoadingState extends AddQuoteState {}

final class AddQuoteLoadedState extends AddQuoteState {
  final QuoteModel quote;
  const AddQuoteLoadedState({required this.quote});

  @override
  List<Object> get props => [quote];
}

final class AddQuoteErrorState extends AddQuoteState {
  final String error;

  const AddQuoteErrorState({required this.error});
  @override
  List<Object> get props => [error];
}
