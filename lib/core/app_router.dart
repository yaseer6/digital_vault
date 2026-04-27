import 'package:digital_vault/pages/category_detail_page.dart';
import 'package:digital_vault/pages/upload_file_page.dart';
import 'package:flutter/material.dart';
import '../pages/home_page.dart';

class AppRouter {
  static const String home = '/home_page';
  static const String uploadFile = '/upload_file_page';
  static const String categoryDetail = '/category_detail_page';

  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch(settings.name) {
      case home:
        return MaterialPageRoute(builder: (context) => const HomePage());
      case uploadFile:
        return MaterialPageRoute(builder: (context) => const UploadFilePage());
      case categoryDetail:
        final categoryTitle = settings.arguments as String;
        return MaterialPageRoute(builder: (context) => CategoryDetailPage(categoryTitle: categoryTitle));
      default:
        return MaterialPageRoute(
          builder: (context) => Scaffold(
            body: Center(
              child: Text('No route defined for ${settings.name}'),
            ),
          ),
        );
    }
  }
}