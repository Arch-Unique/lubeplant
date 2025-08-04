import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:icons_plus/icons_plus.dart';
import 'package:lubeplant/src/features/dashboard/views/inventory/inbound_table.dart';
import 'package:lubeplant/src/features/dashboard/views/settings/settings_views.dart';
import 'package:lubeplant/src/global/ui/ui_barrel.dart';
import 'package:lubeplant/src/global/ui/widgets/others/containers.dart';
import 'package:lubeplant/src/src_barrel.dart';

import '../../global/services/app_service.dart';

class NavBarActions {
  final String title;
  final Widget subWidget;

  NavBarActions(this.title, this.subWidget);
}

class NavBarTemplate extends StatelessWidget {
  const NavBarTemplate(this.title, this.nba, {super.key});
  final String title;
  final List<NavBarActions> nba;

  @override
  Widget build(BuildContext context) {
    RxInt curMode = 0.obs;

    return Scaffold(
      body: Column(
        children: [
          AppHeader(title),
          Expanded(
              child: Row(
            children: [
              CurvedContainer(
                radius: 0,
                width: 200,
                child: Column(
                    children: List.generate(nba.length, (i) {
                  final e = nba[i];
                  return Obx(() {
                    return CurvedContainer(
                      // width: (Ui.width(context) - 80) / 3,
                      radius: 0,
                      onPressed: () {
                        curMode.value = i;
                      },
                      color: curMode.value == i
                          ? AppColors.primaryColor
                          : AppColors.white,
                      border: Border(
                          bottom: BorderSide(color: AppColors.borderColor)),
                      padding: EdgeInsets.all(8),
                      child: Center(
                          child: AppText.thin(e.title,
                              fontSize: 14,
                              alignment: TextAlign.center,
                              color: curMode.value != i
                                  ? AppColors.primaryColor
                                  : AppColors.white)),
                    );
                  });
                })),
              ),
              Expanded(child: ProductCodingSetup())
            ],
          ))
        ],
      ),
    );
  }
}

class AppHeader extends StatelessWidget {
  const AppHeader(this.title, {super.key});
  final String title;

  @override
  Widget build(BuildContext context) {
    return CurvedContainer(
      radius: 8,
      padding: EdgeInsets.all(8),
      child: Row(
        children: [
          AppBackButton(),
          Ui.boxWidth(24),
          AppText.bold(title),
          Spacer(),
          AppText.thin("Current User: ", fontSize: 12),
          AppText.medium(Get.find<AppService>().currentUser.value.fullname,
              fontSize: 12),
          Ui.boxWidth(24),
          AppIcon(
            Iconsax.notification_bing_outline,
            color: AppColors.primaryColor,
          ),
          Ui.boxWidth(24),
        ],
      ),
    );
  }
}

class AppForm extends StatelessWidget {
  const AppForm({required this.controller, required this.child, super.key});
  final Widget child;
  final AppFormController controller;

  @override
  Widget build(BuildContext context) {
    return Form(key: controller.formKey, child: child);
  }
}

class AppFormController {
  final formKey = GlobalKey<FormState>();
  final tecs = List.generate(40, (i) => TextEditingController());

  bool validate() {
    return formKey.currentState!.validate();
  }
}
