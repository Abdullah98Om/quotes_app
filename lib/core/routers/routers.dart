import 'package:flutter/material.dart';
import 'package:quotes_app/view/add_new_quote_page/add_new_quote_page.dart';
import 'package:quotes_app/view/quotes_page/quotes_page.dart';
import 'routers_name.dart';

class Routes {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    final routes = <String, WidgetBuilder>{
      RoutesName.quotesPage: (_) => const QuotesPage(),
      RoutesName.addNewQuotePage: (_) => const AddNewQuotePage(),
    };

    final pageBuilder = routes[settings.name];
    if (pageBuilder == null) {
      return _errorRoute();
    }

    return MaterialPageRoute(builder: pageBuilder, settings: settings);
  }

  static Route<dynamic> _errorRoute() {
    return MaterialPageRoute(
      builder: (_) => const Scaffold(
        backgroundColor: Colors.white,
        body: Center(
          child: Text('لا توجد صفحة ..', style: TextStyle(color: Colors.black)),
        ),
      ),
    );
  }
}
