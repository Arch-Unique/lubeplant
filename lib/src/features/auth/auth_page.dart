import 'package:lubeplant/src/features/auth/controllers/auth_controller.dart';
import 'package:lubeplant/src/features/auth/forgot_password_page.dart';
import 'package:lubeplant/src/global/ui/ui_barrel.dart';
import 'package:lubeplant/src/global/ui/widgets/fields/custom_textfield.dart';
import 'package:lubeplant/src/global/ui/widgets/others/containers.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../src_barrel.dart';

class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key});

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  final controller = AuthController();

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return SinglePageScaffold(
        title: controller.authMode.value.title,
        safeArea: true,
        hb: false,
        child: CenterScaffold(
          child: Padding(
            padding: EdgeInsets.all(24),
            child: Form(
              key: controller.authKey,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CustomTextField(
                    "Email",
                    controller.tecs[1],
                    label: "Email",
                    varl: FPL.email,
                  ),
                  CustomTextField.password(
                      "* * * * * * * *", controller.tecs[2],
                      label: "Password", hbp: controller.isRegister),
                  actionButtons(),
                ],
              ),
            ),
          ),
        ),
      );
    });
  }

  actionButtons() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          width: Ui.width(context) - 32,
          height: 40,
        ),
        AppButton(
          onPressed: () async {
            await controller.onAuthPressed();
          },
          text: controller.authMode.value.title,
        ),
        Ui.boxHeight(4),
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 16.0),
          child: InkWell(
              onTap: () {
                Get.to(ForgotPasswordScreen());
              },
              child: Ui.padding(child: AppText.thin("Forgot Password"))),
        ),
        Ui.boxHeight(4),
      ],
    );
  }
}
