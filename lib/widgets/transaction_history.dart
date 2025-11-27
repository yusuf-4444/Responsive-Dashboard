import 'package:flutter/material.dart';
import 'package:responsive_dash_board/widgets/transaction_history_header.dart';
import 'package:responsive_dash_board/widgets/transaction_history_list.dart';

class TransactionsHistory extends StatelessWidget {
  const TransactionsHistory({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      children: [
        Divider(color: Color(0xffF1F1F1)),
        SizedBox(height: 20),
        TransactionsHistoryHeader(),
        SizedBox(height: 25),
        TransactionsHistoryList(),
      ],
    );
  }
}
