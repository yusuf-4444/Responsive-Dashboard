import 'package:flutter/material.dart';
import 'package:responsive_dash_board/widgets/all_expenses_quick_invoice.dart';
import 'package:responsive_dash_board/widgets/income.dart';
import 'package:responsive_dash_board/widgets/my_card.dart';

class DashboardMobileLayout extends StatelessWidget {
  const DashboardMobileLayout({super.key});

  @override
  Widget build(BuildContext context) {
    return const SingleChildScrollView(
      child: Column(
        children: [AllExpensesAndQuickInvoice(), MyCard(), Income()],
      ),
    );
  }
}
