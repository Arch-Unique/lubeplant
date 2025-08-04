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

import '../../global/ui/widgets/fields/custom_textfield.dart';
import '../auth/controllers/auth_controller.dart';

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
    final actionTitle = [
      ["Daily Shift Operation", "Downtime Operation"],
      [
        "Customer Management",
        "Product Management",
        "Pending PFI Orders",
        "Release PFI For Approval/Production",
        "Approve PFI",
        "Lubes Packsize Registration",
        "Lubes Product Matrix",
        "Grease Product Registration",
        "Grease Product Matrix",
        "Grease Product Cost",
        "Lubes Product Cost",
        "Inventory Product",
        "Inventory Duty Management"
      ],
      [
        "Start/Stop Shift",
        "Recipes",
        "Lab Pending Orders",
        "Assign Blending Recipe",
        "Blending QC",
        "Assign Plastic Recipe",
        "Plastic QC",
        "Flushing QC",
        "Lab Test Parameters",
        "General Downtime"
      ],
      ["Quotation & PFI Management"],
      ["PO Status", "Work Order", "Internal Plastic Work Order"],
      [
        "Start/Stop Shift",
        "Pending Orders",
        "Flushing Operation",
        "Pending Stock",
        "Daily Flling Operation",
        "Filling Record",
        "Filling History",
        "General Downtime"
      ],
      [
        "Start/Stop Shift",
        "Pending Orders",
        "Pending Stock",
        "Daily Blending Operation",
        "Blending Record",
        "Blending History",
        "General Downtime"
      ],
      [
        "Start/Stop Shift",
        "Pending Orders",
        "Pending Stock",
        "Daily Plastic Operation",
        "Plastic Record",
        "Plastic History",
        "General Downtime"
      ],
      [
        "Stock Summary",
        "Stock Request",
        "Inbound",
        "Transfer",
        "Outbound",
        "View Transfers",
        "Inbound Quality Approval"
      ],
      ["Work Order Summary", "Daily WO Reports"],
      [
        "User Accounts",
        "Bank Accounts",
        "Accessories",
        "Currency Rate Setup",
        "Update Incoterms",
        "Shifts Setup",
        "Location Setup",
        "Register Machine Downtime Causes",
        "Waste Management Setup",
        "User Login History",
        "Recipe Timeout Setup",
        "Tank Setup",
        "Product Classification Setup",
        "Product Coding Setup",
        "Update Machine Capacity",
        "Breaktime Setup"
      ],
    ];

    final controller = AuthController();
    RxString oldPass = "".obs;
    controller.tecs[3].addListener(() {
      oldPass.value = controller.tecs[3].text;
    });
    return Scaffold(
      body: Row(
        children: [
          Column(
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
                    AppText.bold(
                        Get.find<AppService>().currentUser.value.fullname,
                        fontSize: 20),
                    Ui.boxHeight(8),
                    AppText.thin(
                        "Email: ${Get.find<AppService>().currentUser.value.email}"),
                    Ui.boxHeight(8),
                    AppText.thin("Role: Admin"),
                    Ui.boxHeight(12),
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
                  // height: Ui.height(context),
                  width: Ui.width(context) * 0.3,
                  radius: 12,
                  margin: EdgeInsets.all(8),
                  padding: EdgeInsets.all(16),
                  child: Column(
                    children: [
                      // Spacer(),
                      AppIcon(
                        Iconsax.password_check_outline,
                        size: 48,
                      ),
                      Ui.boxHeight(12),
                      AppText.bold(
                        "Change Password",
                        fontSize: 20),
                    Ui.boxHeight(24),
                      Expanded(
                        child: Form(
                          key: controller.rpKey,
                          child: Column(
                            children: [
                              CustomTextField.password(
                                "",
                                controller.tecs[3],
                                label: "New Password",
                              ),
                              Obx(() => CustomTextField.password(
                                  "", controller.tecs[4],
                                  label: "Confirm Password",
                                  oldPass: oldPass.value)),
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
                    ],
                  ),
                ),
              ),
            ],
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
                      Get.to(NavBarTemplate(
                          titles[i],
                          actionTitle[i].map((e) {
                            return NavBarActions(e, Placeholder());
                          }).toList()));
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
