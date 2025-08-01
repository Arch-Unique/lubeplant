import 'dart:async';

import 'package:lubeplant/fcm_functions.dart';
// import 'package:lubeplant/src/features/dashboard/controllers/dashboard_controller.dart';
import 'package:lubeplant/src/global/model/user.dart';
import 'package:lubeplant/src/global/services/barrel.dart';
import 'package:lubeplant/src/plugin/jwt.dart';
import 'package:lubeplant/src/src_barrel.dart';
import 'package:lubeplant/src/utils/constants/prefs/prefs.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';

class AppService extends GetxService {
  Rx<User> currentUser = User().obs;
  RxBool hasOpenedOnboarding = false.obs;
  RxBool isLoggedIn = false.obs;
  final apiService = Get.find<DioApiService>();
  final prefService = Get.find<MyPrefService>();

  initUserConfig() async {
    try {
  await _setLoginStatus();
  if (isLoggedIn.value) {
    await _setCurrentUser();
  }
}  catch (e) {
  isLoggedIn.value = false;
}
  }

  loginUser(String jwt, String refreshJwt) async {
    await _saveJWT(jwt, refreshJwt);
    await _setCurrentUser();
  }

  logout() async {
    // await apiService.post(AppUrls.logout);
    await _logout();
    // Get.find<DashboardController>().resetInit();
    currentUser.value = User();
  }

  //252943962

  _saveUser() async {
    await prefService.saveAll({
      MyPrefs.mpLoggedInEmail: currentUser.value.email,
      MyPrefs.mpFullName: currentUser.value.fullname,
      MyPrefs.mpPhone: currentUser.value.phone
    });
  }

  _logout() async {
    final b = prefService.get(MyPrefs.mpLogin3rdParty) ?? false;
    if (b) {
      // final c = await GoogleSignIn().isSignedIn();
      // if (c) {
      //   await GoogleSignIn().disconnect();
      // }
    }
    await prefService.eraseAllExcept(MyPrefs.hasOpenedOnboarding);
  }

  _saveJWT(String jwt, String refreshJwt) async {
    final msg = Jwt.parseJwt(jwt);
    await prefService.saveAll({
      MyPrefs.mpLoginExpiry: msg["exp"],
      MyPrefs.mpUserJWT: jwt,
      MyPrefs.mpUserID: msg["id"],
      MyPrefs.mpIsLoggedIn: true,
      MyPrefs.mpUserRefreshJWT: refreshJwt,
    });
  }

  _refreshToken() async {
    final res = await apiService.post(AppUrls.refreshToken,
        data: {"refresh": prefService.get(MyPrefs.mpUserRefreshJWT)});
    await _saveJWT(res.data["jwt"], res.data["refresh"]);
  }

  _setCurrentUser() async {
    final res = await apiService.get(AppUrls.getProfile);
    final user = User.fromJson(res.data["data"]);
    currentUser.value = user;
    if(kIsWeb && user.role != UserRole.admin){
      await logout();
      throw "Unauthorized Entry";
    }
    _saveUser();
    _listenToRefreshTokenExpiry();
    //send fcm token to backend
   
  }

  // 952

  refreshUser() async {
    final res = await apiService.get(AppUrls.getProfile );
    final user = User.fromJson(res.data["data"]);
    currentUser.value = user;
    currentUser.refresh();
    _saveUser();
  }

  _setLoginStatus() async {
    final e = prefService.get(MyPrefs.mpLoginExpiry) ?? 0;
    if (e != 0 && DateTime.now().millisecondsSinceEpoch > e * 1000) {
      //await _refreshToken();
      isLoggedIn.value = true;
    }
    isLoggedIn.value = prefService.get(MyPrefs.mpIsLoggedIn) ?? false;
  }

  _listenToRefreshTokenExpiry() {
    Timer.periodic(const Duration(minutes: 1), (timer) async {
      final e = prefService.get(MyPrefs.mpLoginExpiry) ?? 0;
      if (e == 0) {
        timer.cancel();
      } else if (DateTime.now().millisecondsSinceEpoch - (e * 1000) > 100000) {
        await _refreshToken();
      }
    });
  }
}
