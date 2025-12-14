part of 'quotes_cubit.dart';

sealed class QuotesState extends Equatable {}

final class QuotesInitialState extends QuotesState {
  @override
  List<Object?> get props => [];
}

final class QuotesLoadedState extends QuotesState {
  final List<QuoteModel> quotes;

  QuotesLoadedState({required this.quotes});

  @override
  List<Object?> get props => [quotes];
}

final class QuotesErrorState extends QuotesState {
  final String error;

  QuotesErrorState({required this.error});

  @override
  List<Object?> get props => [error];
}
