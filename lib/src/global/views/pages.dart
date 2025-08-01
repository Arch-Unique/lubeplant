import 'package:lubeplant/src/features/auth/auth_page.dart';
import 'package:lubeplant/src/features/dashboard/explorer.dart';
import 'package:lubeplant/src/src_barrel.dart';
import 'package:lubeplant/src/utils/constants/routes/middleware/auth_middleware.dart';
import 'package:get/get.dart';

class AppPages {
  static List<GetPage> getPages = [
    GetPage(
        name: AppRoutes.home,
        page: () => DashboardScreen(),
        middlewares: [AuthMiddleWare()]),
    GetPage(
      name: AppRoutes.auth,
      page: () => AuthScreen(),
    ),
  ];
}
