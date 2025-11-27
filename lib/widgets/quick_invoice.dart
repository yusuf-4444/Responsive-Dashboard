import 'package:flutter/material.dart';
import 'package:responsive_dash_board/widgets/custom_back_ground_container.dart';
import 'package:responsive_dash_board/widgets/lastest_transactions.dart';
import 'package:responsive_dash_board/widgets/quick_invoice_form.dart';
import 'package:responsive_dash_board/widgets/quick_invoice_header.dart';

class QuickInvoice extends StatelessWidget {
  const QuickInvoice({super.key});

  @override
  Widget build(BuildContext context) {
    return const CustomBackGroundContainer(
      widget: Column(
        children: [
          QuickInvoiceHeader(),
          SizedBox(height: 24),
          LatestTransactions(),
          SizedBox(height: 24),
          Divider(color: Color(0xffF1F1F1)),
          SizedBox(height: 24),
          QuickInvoiceForm(),
        ],
      ),
    );
  }
}
