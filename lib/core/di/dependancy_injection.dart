import 'package:get_it/get_it.dart';
import 'package:quotes_app/core/api/dio_client.dart';
import 'package:quotes_app/data/services/quotes_service.dart';
import 'package:quotes_app/viewmodel/add_quote_view_model/add_quote_cubit.dart';

import '../../viewmodel/quotes_view_model/quotes_cubit.dart' show QuotesCubit;

GetIt getIt = GetIt.instance;

class DependancyInjection {
  static Future<void> init() async {
    //////////////////////////////////////////////////////////////////////////////////////////////////////////
    /////////////////////////////////// Servies /////////////////////////////////////////////////////////////////////////////////////////////////////////////

    // Quotes Service
    getIt.registerLazySingleton<ApiClient>(() => ApiClient());
    getIt.registerLazySingleton<QuotesService>(
      () => QuotesService(getIt<ApiClient>()),
    );

    /////////////////////////////////////////////////////////////////////////////////////////////////////
    //////////////////////////////////// Bloc && Cubit ///////////////////////////////////////////////////////////////////////////////////

    //   QuotesCubit Cubit
    getIt.registerLazySingleton<QuotesCubit>(
      () => QuotesCubit(getIt<QuotesService>()),
    );

    getIt.registerFactory<AddQuoteCubit>(
      () => AddQuoteCubit(getIt<QuotesService>()),
    );
  }
}
