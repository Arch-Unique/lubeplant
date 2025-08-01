import 'package:lubeplant/src/features/auth/auth_page.dart';
import 'package:lubeplant/src/features/auth/controllers/auth_controller.dart';
import 'package:lubeplant/src/global/ui/widgets/fields/custom_textfield.dart';
import 'package:lubeplant/src/global/ui/widgets/others/containers.dart';
import 'package:lubeplant/src/src_barrel.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../global/ui/ui_barrel.dart';

class ForgotPasswordScreen extends StatelessWidget {
  ForgotPasswordScreen({super.key});

  final controller = AuthController();

  @override
  Widget build(BuildContext context) {
    return SinglePageScaffold(
      title: "Forgot Password",
      child: CenterScaffold(
        child: Ui.padding(
          child: Form(
            key: controller.fpKey,
            child: Column(
              children: [
                CustomTextField(
                  "Email",
                  controller.tecs[1],
                  label: "Email",
                ),
                const Spacer(),
                AppButton(
                  onPressed: () async {
                    await controller.onFPPressed();
                  },
                  text: "Send Password Reset Link",
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class ForgotPasswordSuccess extends StatelessWidget {
  const ForgotPasswordSuccess({super.key});

  @override
  Widget build(BuildContext context) {
    return SinglePageScaffold(
      title: "Forgot Password",
      child: CenterScaffold(
        child: Ui.padding(
          child: Column(
            children: [
              const Spacer(),
              AppIcon(
                Icons.check_circle,
                color: AppColors.primaryColor,
                size: 120,
              ),
              AppText.bold("Password Reset Link Sent", fontSize: 24,alignment: TextAlign.center),
              AppText.thin(
                  "A password reset link has been sent to your email. Click the link to reset your password",
                  color: AppColors.lightTextColor,alignment: TextAlign.center),
              const Spacer(),
              AppButton(
                onPressed: () {
                  Get.offAll(AuthScreen());
                },
                text: "Login",
              )
            ],
          ),
        ),
      ),
    );
  }
}

class ResetPasswordScreen extends StatelessWidget {
  ResetPasswordScreen({super.key});
  final controller = AuthController();

  @override
  Widget build(BuildContext context) {
    RxString oldPass = "".obs;
    controller.tecs[3].addListener(() {
      oldPass.value = controller.tecs[3].text;
    });
    return SinglePageScaffold(
      title: "Reset Password",
      child: CenterScaffold(
        child: Ui.padding(
          child: Form(
            key: controller.rpKey,
            child: Column(
              children: [
                CustomTextField.password(
                  "",
                  controller.tecs[3],
                  label: "New Password",
                ),
                Obx(() => CustomTextField.password("", controller.tecs[4],
                    label: "Confirm Password", oldPass: oldPass.value)),
                const Spacer(),
                AppButton(
                  onPressed: () async {
                    await controller.onRPPressed();
                  },
                  text: "Reset Password",
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
