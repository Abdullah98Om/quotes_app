import 'package:flutter/material.dart';
import 'package:quotes_app/core/routers/routers.dart';
import 'package:quotes_app/core/routers/routers_name.dart';
import 'package:quotes_app/core/theme/app_theme.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,

      onGenerateRoute: Routes.generateRoute,
      initialRoute: RoutesName.quotesPage,
    );
  }
}
