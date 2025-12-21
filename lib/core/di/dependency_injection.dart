import 'package:get_it/get_it.dart';
import 'package:quotes_app/core/api/dio_client.dart';
import 'package:quotes_app/core/cache/cache_service.dart';
import 'package:quotes_app/data/services/quotes_service.dart';
import 'package:quotes_app/viewmodel/add_quote_view_model/add_quote_cubit.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../viewmodel/quotes_view_model/quotes_cubit.dart' show QuotesCubit;

GetIt getIt = GetIt.instance;

class DependencyInjection {
  static Future<void> init() async {
    // SharedPreferences
    final prefs = await SharedPreferences.getInstance();
    getIt.registerLazySingleton<SharedPreferences>(() => prefs);

    // Cache Service
    getIt.registerLazySingleton<CacheService>(
      () => CacheService(getIt<SharedPreferences>()),
    );

    // API Client
    getIt.registerLazySingleton<ApiClient>(() => ApiClient());

    // Quotes Service
    getIt.registerLazySingleton<QuotesService>(
      () => QuotesService(getIt<ApiClient>(), getIt<CacheService>()),
    );

    // QuotesCubit
    getIt.registerLazySingleton<QuotesCubit>(
      () => QuotesCubit(getIt<QuotesService>()),
    );

    // AddQuoteCubit
    getIt.registerFactory<AddQuoteCubit>(
      () => AddQuoteCubit(getIt<QuotesService>()),
    );
  }
}
