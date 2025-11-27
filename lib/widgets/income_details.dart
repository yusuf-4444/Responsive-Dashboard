import 'package:flutter/material.dart';
import 'package:responsive_dash_board/core/utils/app_styles.dart';
import 'package:responsive_dash_board/models/incom_details_model.dart';

class IncomeDetails extends StatelessWidget {
  const IncomeDetails({super.key, required this.incomDetailsModel});

  final IncomDetailsModel incomDetailsModel;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ListTile(
          leading: Container(
            height: 12,
            width: 12,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(6),
              color: incomDetailsModel.iconColor,
            ),
          ),
          title: FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              incomDetailsModel.title,
              style: AppStyles.styleRegular16.copyWith(
                color: const Color(0xff064061),
                fontSize: 14,
              ),
            ),
          ),
          trailing: Text(
            incomDetailsModel.value,
            style: AppStyles.styleMedium16.copyWith(
              color: const Color(0xff208CC8),
            ),
          ),
        ),
      ],
    );
  }
}

class IncomeDetailsListView extends StatelessWidget {
  const IncomeDetailsListView({super.key});
  static const List<IncomDetailsModel> item = [
    IncomDetailsModel(
      iconColor: Color(0xff208CC8),
      title: "Design Service",
      value: "%40",
    ),
    IncomDetailsModel(
      iconColor: Color(0xff4EB7F2),
      title: "Design Product",
      value: "%40",
    ),
    IncomDetailsModel(
      iconColor: Color(0xff064061),
      title: "Product Royalti",
      value: "%40",
    ),
    IncomDetailsModel(
      iconColor: Color(0xffE2DECD),
      title: "Other",
      value: "%40",
    ),
  ];
  @override
  Widget build(BuildContext context) {
    return Column(
      children: List.generate(item.length, (index) {
        return IncomeDetails(incomDetailsModel: item[index]);
      }),
    );
  }
}
