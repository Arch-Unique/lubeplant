import 'package:flutter/material.dart';
import 'package:lubeplant/src/features/dashboard/shared.dart';
import 'package:lubeplant/src/global/ui/ui_barrel.dart';
import 'package:lubeplant/src/global/ui/widgets/fields/custom_dropdown.dart';
import 'package:lubeplant/src/global/ui/widgets/fields/custom_textfield.dart';
import 'package:lubeplant/src/global/ui/widgets/others/containers.dart';
import 'package:lubeplant/src/src_barrel.dart';

class BreakTimeSetup extends StatelessWidget {
  const BreakTimeSetup({super.key});

  @override
  Widget build(BuildContext context) {
    final fc = AppFormController();
    return Ui.padding(
      child: CenterScaffold(
        child: AppForm(
            controller: fc,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CustomTextField(
                  "30",
                  fc.tecs[0],
                  label: "Enter Break Time (mins)",
                  varl: FPL.number,
                ),
                AppButton(
                  onPressed: () {
                    fc.validate();
                  },
                  text: "Save",
                )
              ],
            )),
      ),
    );
  }
}

class ProductCodingSetup extends StatelessWidget {
  const ProductCodingSetup({super.key});

  @override
  Widget build(BuildContext context) {
    final fc = AppFormController();
    return Ui.padding(
      child: CenterScaffold(
        child: AppForm(
            controller: fc,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CustomDropdown.city(hint: "", selectedValue: null, onChanged: (v){}, cities: ["All","Hello"],label: "Select Catgory"),
                CustomTextField(
                  "",
                  fc.tecs[0],
                  label: "Item description",
                ),
                CustomTextField(
                  "",
                  fc.tecs[1],
                  label: "Code",
                ),
                CustomTextField(
                  "",
                  fc.tecs[2],
                  label: "Family Code",
                ),
                AppButton(
                  onPressed: () {
                    fc.validate();
                  },
                  text: "Save",
                )
              ],
            )),
      ),
    );
  }
}