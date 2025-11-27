import 'package:flutter/material.dart';
import 'package:responsive_dash_board/core/utils/app_styles.dart';
import 'package:responsive_dash_board/models/transaction_history_model.dart';

class TransactionHistoryBody extends StatelessWidget {
  const TransactionHistoryBody({
    super.key,
    required this.transactionHistoryModel,
    this.color,
  });

  final TransactionHistoryModel transactionHistoryModel;

  final Color? color;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(color: Color(0xffFAFAFA)),
      child: ListTile(
        title: Text(
          transactionHistoryModel.text,
          style: AppStyles.styleSemiBold16,
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 6.0),
          child: Text(
            transactionHistoryModel.date,
            style: AppStyles.styleRegular16.copyWith(
              color: const Color(0xffAAAAAA),
            ),
          ),
        ),
        trailing: Text(
          transactionHistoryModel.price,
          style: AppStyles.styleSemiBold20.copyWith(
            color: color ?? const Color(0xff7DD97B),
          ),
        ),
      ),
    );
  }
}
