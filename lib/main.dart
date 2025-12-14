import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:quotes_app/core/di/dependancy_injection.dart';
import 'package:quotes_app/core/routers/routers.dart';
import 'package:quotes_app/core/routers/routers_name.dart';
import 'package:quotes_app/core/theme/app_theme.dart';
import 'package:quotes_app/viewmodel/quotes_view_model/quotes_cubit.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await DependancyInjection.init();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<QuotesCubit>(create: (_) => getIt<QuotesCubit>()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light,
        onGenerateRoute: Routes.generateRoute,
        initialRoute: RoutesName.quotesPage,
      ),
    );
  }
}
