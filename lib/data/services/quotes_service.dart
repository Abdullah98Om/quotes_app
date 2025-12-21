import 'package:quotes_app/core/api/dio_client.dart';
import 'package:fpdart/fpdart.dart';
import 'package:quotes_app/core/cache/cache_service.dart';
import 'package:quotes_app/core/error/failure.dart';
import 'package:quotes_app/core/util/check_network.dart';
import 'package:quotes_app/data/model/quote_model.dart';
import '../../core/api/end_points.dart';
import '../../core/error/server_exception.dart';

class QuotesService {
  final ApiClient _apiClient;
  final CacheService _cacheService;

  QuotesService(this._apiClient, this._cacheService);

  Future<Either<Failure, List<QuoteModel>>> getAllQuotes() async {
    try {
      if (await testInternet()) {
        final responseData = await _apiClient.get(EndPoints.baseUrl);

        final List<QuoteModel> quotes = (responseData as List)
            .map((e) => QuoteModel.fromJson(e))
            .toList();

        final reversedQuotes = quotes.reversed.toList();

        // Save to cache
        await _cacheService.cacheQuotes(reversedQuotes);

        return right(reversedQuotes);
      } else {
        // Try to retrieve from cache
        final cachedQuotes = _cacheService.getCachedQuotes();
        if (cachedQuotes != null && cachedQuotes.isNotEmpty) {
          return right(cachedQuotes);
        }

        return left(
          Failure(message: "No internet connection and no cached data"),
        );
      }
    } on ServerException catch (e) {
      // On error, try to retrieve from cache
      final cachedQuotes = _cacheService.getCachedQuotes();
      if (cachedQuotes != null && cachedQuotes.isNotEmpty) {
        return right(cachedQuotes);
      }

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

        // Update cache
        final cachedQuotes = _cacheService.getCachedQuotes() ?? [];
        cachedQuotes.insert(0, quote);
        await _cacheService.cacheQuotes(cachedQuotes);

        return right(quote);
      } else {
        return left(Failure(message: "No internet connection"));
      }
    } on ServerException catch (e) {
      return left(Failure(message: e.message));
    }
  }
}
