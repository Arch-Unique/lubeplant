
import 'package:lubeplant/src/src_barrel.dart';
import 'package:get/get.dart';

import '../../../global/services/barrel.dart';

class AuthRepo extends GetxController {
  final apiService = Get.find<DioApiService>();
  final prefService = Get.find<MyPrefService>();
  final appService = Get.find<AppService>();
  // final dbRepo = Get.find<DashboardRepo>();

  login(String email, String password) async {
    final res = await apiService.post(AppUrls.login,
        data: {"email": email, "password": password}, hasToken: false);
    if (res.statusCode!.isSuccess()) {
      await appService.loginUser(
          res.data["data"]["jwt"], res.data["data"]["refresh"]);
    } else {
      throw res.data["error"];
    }
  }

  
  Future<String> forgotPassword(String email) async {
    final res = await apiService.post(AppUrls.forgotPassword,
        data: {"email": email}, hasToken: false);
    if (res.statusCode!.isSuccess()) {
      return res.data["data"];
    }
    return "";
  }
}
