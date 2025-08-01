import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:icons_plus/icons_plus.dart';
import 'package:lubeplant/src/features/auth/auth_page.dart';
import 'package:lubeplant/src/features/dashboard/shared.dart';
import 'package:lubeplant/src/global/services/app_service.dart';
import 'package:lubeplant/src/global/ui/functions/ui_functions.dart';
import 'package:lubeplant/src/global/ui/ui_barrel.dart';
import 'package:lubeplant/src/global/ui/widgets/others/containers.dart';
import 'package:lubeplant/src/src_barrel.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final titles = [
      "General Operations",
      "Sales",
      "Laboratory",
      "Finance",
      "Demand Planning",
      "Filling",
      "Blending",
      "Plastic",
      "Inventory & Shipping",
      "Reports",
      "Settings"
    ];
    print("${Ui.width(context)} ${Ui.height(context)}");
    return Scaffold(
      body: Row(
        children: [
          CurvedContainer(
            // height: Ui.height(context),
            width: Ui.width(context) * 0.3,
            radius: 12,
            margin: EdgeInsets.all(8),
            padding: EdgeInsets.all(16),
            child: Column(
              children: [
                // Spacer(),
                AppIcon(
                  Iconsax.user_outline,
                  size: 48,
                ),
                Ui.boxHeight(24),
                AppText.bold(Get.find<AppService>().currentUser.value.fullname,
                    fontSize: 20),
                Ui.boxHeight(8),
                AppText.thin(
                    "Email: ${Get.find<AppService>().currentUser.value.email}"),
                Ui.boxHeight(8),
                AppText.thin("Role: Admin"),
                Spacer(),
                AppButton(
                  onPressed: () async {
                    await Get.find<AppService>().logout();
                    Get.offAll(AuthScreen());
                  },
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      AppIcon(
                        Iconsax.logout_1_outline,
                        color: AppColors.white,
                      ),
                      Ui.boxWidth(24),
                      AppText.button("Log Out")
                    ],
                  ),
                )
              ],
            ),
          ),
          Expanded(
              child: CurvedContainer(
            margin: EdgeInsets.all(8),
            padding: EdgeInsets.only(top: 16),
            child: Column(children: [
              AppIcon(
                Iconsax.home_2_outline,
                size: 48,
              ),
              Ui.boxHeight(24),
              AppText.bold("Dashboard", fontSize: 20),
              Ui.boxHeight(8),
              ...List.generate(titles.length, (i) {
                return Expanded(
                  child: CurvedContainer(
                    // width: (Ui.width(context) - 80) / 3,
                    radius: 0,
                    onPressed: () {
                      Get.to(NavBarTemplate(titles[i], [
                        NavBarActions("General Downtime", Placeholder()),
                        NavBarActions("Downtime Operations", Placeholder()),
                        NavBarActions("General Downtime", Placeholder()),
                      ]));
                    },
                    color: AppColors.white,
                    border: Border(
                        bottom: BorderSide(color: AppColors.borderColor)),
                    // padding: EdgeInsets.all(8),
                    child: Center(
                        child: AppText.thin(titles[i],
                            alignment: TextAlign.center)),
                  ),
                );
              }),
            ]),
          )),
          CurvedContainer(
            // height: Ui.height(context),
            width: Ui.width(context) * 0.3,
            radius: 12,
            margin: EdgeInsets.all(8),
            padding: EdgeInsets.all(16),
            child: Column(
              children: [
                AppIcon(
                  Iconsax.notification_1_outline,
                  size: 48,
                ),
                Ui.boxHeight(24),
                AppText.bold("Notifications", fontSize: 20),
                Ui.boxHeight(8),
                Spacer(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
