import 'package:flutter/material.dart';

import '../features/vault/screens/category_detail_page.dart';
import '../features/vault/screens/upload_file_page.dart';
import '../features/home/screens/home_page.dart';
import '../features/profile/screens/profile_page.dart';
import '../shared/models/file_model.dart';

class AppRouter {
  static const String home = '/home_page';
  static const String uploadFile = '/upload_file_page';
  static const String categoryDetail = '/category_detail_page';
  static const String profilePage = '/profile_details_page';

  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch(settings.name) {
      case home:
        return MaterialPageRoute(builder: (context) => const HomePage());
      case uploadFile:
        return MaterialPageRoute(builder: (context) => const UploadFilePage());
      case categoryDetail:
        final category = settings.arguments as Category;
        return MaterialPageRoute(builder: (context) => CategoryDetailPage(category: category));
      case profilePage:
        return MaterialPageRoute(builder: (context) => const ProfilePage());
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