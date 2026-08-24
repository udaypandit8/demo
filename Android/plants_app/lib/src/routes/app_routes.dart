import 'package:flutter/cupertino.dart';
import 'package:plants_app/src/modules/home/main_screen.dart';
import '../modules/auth/login_screen.dart';
import '../modules/auth/register_screen.dart';
class AppRoutes {
  static Map<String, WidgetBuilder> routes = {

    '/login': (context) => LoginScreen(),

    '/register': (context) => RegisterScreen(),

    '/main': (context) => MainScreen(),

  };
}