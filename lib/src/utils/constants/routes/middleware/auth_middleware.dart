import 'package:lubeplant/src/global/services/barrel.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../route.dart';

class AuthMiddleWare extends GetMiddleware {
  @override
  RouteSettings? redirect(String? route) {
    final controller = Get.find<AppService>();
    // if (!controller.isLoggedIn.value) {
    //   return const RouteSettings(name: AppRoutes.auth);
    // }
    return super.redirect(route);
  }
}
