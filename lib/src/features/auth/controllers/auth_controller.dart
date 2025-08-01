import 'package:lubeplant/src/features/auth/auth_page.dart';
import 'package:lubeplant/src/features/auth/forgot_password_page.dart';
import 'package:lubeplant/src/features/auth/repository/auth_repo.dart';
import 'package:lubeplant/src/global/model/location.dart';
import 'package:lubeplant/src/global/ui/ui_barrel.dart';
import 'package:lubeplant/src/src_barrel.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AuthController {
  Rx<AuthMode> authMode = AuthMode.login.obs;
  bool get isRegister => authMode.value == AuthMode.register;
  List<Location> locations = [];
  RxBool locationLoading = true.obs;

  /// 0 - full name
  /// 1 - email
  /// 2 - password
  /// 3 - password
  /// 4 - password
  List<TextEditingController> tecs =
      List.generate(6, (i) => TextEditingController());
  final authKey = GlobalKey<FormState>();
  final fpKey = GlobalKey<FormState>();
  final rpKey = GlobalKey<FormState>();
  final authRepo = Get.find<AuthRepo>();

  onAuthPressed() async {
    try {
     if (authKey.currentState!.validate()) {
          //login user
          await authRepo.login(tecs[1].text, tecs[2].text);
          // await dbController.initApp();

          Get.offAllNamed(AppRoutes.dashboard);
        }
    } catch (e) {
      Ui.showError(e.toString());
    }
  }

  onFPPressed() async {
    try {
      if (fpKey.currentState!.validate()) {
        //forgot password
        await authRepo.forgotPassword(tecs[1].text);
        Get.to(ForgotPasswordSuccess());
      }
    } catch (e) {
      Ui.showError(e.toString());
    }
  }

  onRPPressed() async {
    if (rpKey.currentState!.validate()) {
      //forgot password
      Get.to(AuthScreen());
    }
  }
}
