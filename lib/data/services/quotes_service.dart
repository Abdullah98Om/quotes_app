import 'package:quotes_app/core/api/dio_client.dart';
import 'package:fpdart/fpdart.dart';
import 'package:quotes_app/core/error/failure.dart';
import 'package:quotes_app/core/util/check_network.dart';
import 'package:quotes_app/data/model/quote_model.dart';
import '../../core/api/end_points.dart';

class QuotesService {
  final ApiClient _apiClient;
  QuotesService(this._apiClient);

  Future<Either<Failure, List<QuoteModel>>> getAllQuotes() async {
    try {
      if (await testInternet()) {
        final responseData = await _apiClient.get(EndPoints.baseUrl);

        final List<QuoteModel> quotes = (responseData as List)
            .map((e) => QuoteModel.fromJson(e))
            .toList();

        return right(quotes.reversed.toList());
      } else {
        return left(Failure(message: "internetConnectionError"));
      }
    } on ServerException catch (e) {
      return left(Failure(message: e.message));
    }
  }

  Future<Either<Failure, QuoteModel>> createNewQuote(
    QuoteModel newQuote,
  ) async {
    try {
      if (await testInternet()) {
        final responseData = await _apiClient.post(
          EndPoints.baseUrl,
          data: newQuote.toJson(),
        );

        final QuoteModel quote = QuoteModel.fromJson(
          responseData as Map<String, dynamic>,
        );

        return right(quote);
      } else {
        return left(Failure(message: "internetConnectionError"));
      }
    } on ServerException catch (e) {
      return left(Failure(message: e.message));
    }
  }
}
