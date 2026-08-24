import 'package:flutter/cupertino.dart';
import 'package:untitled/src/modules/home/main_screen.dart';

import '../modules/auth/login_screen.dart';
import '../modules/home/main_screen.dart';

class AppRoutes {
  static Map<String, WidgetBuilder> routes = {
    '/login': (context) => LoginScreen(),

    '/main': (context) => MainScreen(),
  };
}