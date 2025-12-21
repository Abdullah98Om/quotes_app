part of 'quotes_cubit.dart';

abstract class QuotesState extends Equatable {
  const QuotesState();

  @override
  List<Object> get props => [];
}

class QuotesInitialState extends QuotesState {}

class QuotesLoadingState extends QuotesState {}

class QuotesLoadedState extends QuotesState {
  final List<QuoteModel> quotes;

  const QuotesLoadedState({required this.quotes});

  @override
  List<Object> get props => [quotes];
}

class QuotesErrorState extends QuotesState {
  final String error;

  const QuotesErrorState({required this.error});

  @override
  List<Object> get props => [error];
}
