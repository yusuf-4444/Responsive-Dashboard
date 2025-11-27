import 'package:flutter/material.dart';
import 'package:responsive_dash_board/widgets/all_expenses_quick_invoice.dart';
import 'package:responsive_dash_board/widgets/custom_drawer.dart';
import 'package:responsive_dash_board/widgets/income.dart';
import 'package:responsive_dash_board/widgets/my_card.dart';

class DashboardDesktopLayout extends StatelessWidget {
  const DashboardDesktopLayout({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Row(
        children: [
          Expanded(child: CustomDrawer()),
          SizedBox(width: 12),
          Expanded(
            flex: 3,
            child: SingleChildScrollView(
              scrollDirection: Axis.vertical,
              child: AllExpensesAndQuickInvoice(),
            ),
          ),
          SizedBox(width: 4),
          Expanded(
            flex: 2,
            child: CustomScrollView(
              slivers: [
                SliverToBoxAdapter(child: MyCard()),
                SliverToBoxAdapter(child: SizedBox(height: 4)),
                SliverFillRemaining(hasScrollBody: false, child: Income()),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
