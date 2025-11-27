import 'package:flutter/material.dart';
import 'package:responsive_dash_board/models/transaction_history_model.dart';
import 'package:responsive_dash_board/widgets/transaction_history_body.dart';

class TransactionsHistoryList extends StatelessWidget {
  const TransactionsHistoryList({super.key});

  static const List<TransactionHistoryModel> data = [
    TransactionHistoryModel(
      text: "Cash Withdrawal",
      date: "13 Apr, 2022 ",
      price: "\$20,129",
    ),

    TransactionHistoryModel(
      text: "Landing Page project",
      date: "13 Apr, 2022 at 3:30 PM",
      price: "\$2,000",
    ),

    TransactionHistoryModel(
      text: "Juni Mobile App project",
      date: "13 Apr, 2022 at 3:30 PM",
      price: "\$20,129",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: List.generate(data.length, (index) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 12.0),
          child: index == 0
              ? TransactionHistoryBody(
                  transactionHistoryModel: data[index],
                  color: const Color(0xffF3735E),
                )
              : TransactionHistoryBody(transactionHistoryModel: data[index]),
        );
      }),
    );
  }
}
