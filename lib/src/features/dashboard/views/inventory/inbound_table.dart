import 'package:flutter/material.dart';
import 'package:lubeplant/src/plugin/comprehensive_table.dart';

class InboundTable extends StatelessWidget {
  const InboundTable({super.key});

  @override
  Widget build(BuildContext context) {
    final tcontroller = ComprehensiveTableController();
    tcontroller.setData(List.generate(500, (i) {
      return CTableRow(data: {
        "id": i + 1,
        "date": DateTime.now().subtract(Duration(days: i)),
        "ponumber": "0PO-$i-798NC",
        "btzorderno": "87F4UGIH743E-$i",
        "workorderno": "WO-2025-0$i-5-BL",
        "status": i % 2 == 0 ? "failed" : "passed",
         "id1": i + 1,
        "date1": DateTime.now().subtract(Duration(days: i)),
        "ponumber1": "0PO-$i-798NC",
        "btzorderno1": "87F4UGIH743E-$i",
        "workorderno1": "WO-2025-0$i-5-BL",
        "status1": i % 2 == 0 ? "failed" : "passed",
      });
    }));
    return ComprehensiveDataTable(columns: [
      CTableColumn(key: "id", title: "Inventory ID"),
      CTableColumn(key: "date", title: "Date"),
      CTableColumn(key: "ponumber", title: "Customer PO No"),
      CTableColumn(key: "btzorderno", title: "BTZ Order No"),
      CTableColumn(key: "workorderno", title: "Work Order No"),
      CTableColumn(key: "status", title: "Status"),
      CTableColumn(key: "id1", title: "Inventory ID"),
      CTableColumn(key: "date1", title: "Date"),
      CTableColumn(key: "ponumber1", title: "Customer PO No"),
      CTableColumn(key: "btzorderno1", title: "BTZ Order No"),
      CTableColumn(key: "workorderno1", title: "Work Order No"),
      CTableColumn(key: "status1", title: "Status"),
    ], controller: tcontroller);
  }
}
