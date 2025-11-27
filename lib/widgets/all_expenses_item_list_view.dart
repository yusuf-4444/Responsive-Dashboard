import 'package:flutter/material.dart';
import 'package:responsive_dash_board/core/utils/app_images.dart';
import 'package:responsive_dash_board/models/all_expenses_item_model.dart';
import 'package:responsive_dash_board/widgets/all_expenses_item.dart';

class AllExpensesItemListView extends StatefulWidget {
  const AllExpensesItemListView({super.key});

  static const List<AllExpensesItemModel> items = [
    AllExpensesItemModel(
      image: Assets.imagesBalance,
      title: "Balance",
      data: "April 2022",
      price: "\$20,129",
    ),
    AllExpensesItemModel(
      image: Assets.imagesIncome,
      title: "Income",
      data: "April 2022",
      price: "\$20,129",
    ),
    AllExpensesItemModel(
      image: Assets.imagesExpenses,
      title: "Expenses",
      data: "April 2022",
      price: "\$20,129",
    ),
  ];

  @override
  State<AllExpensesItemListView> createState() =>
      _AllExpensesItemListViewState();
}

class _AllExpensesItemListViewState extends State<AllExpensesItemListView> {
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: List.generate(AllExpensesItemListView.items.length, (index) {
        return Expanded(
          child: index == 1
              ? AllExpensesItem(
                  allExpensesItemModel: AllExpensesItemListView.items[index],
                  isSelected: selectedIndex == index,
                  onTap: () {
                    if (selectedIndex != index) {
                      selectedIndex = index;
                      setState(() {});
                    }
                  },
                )
              : AllExpensesItem(
                  allExpensesItemModel: AllExpensesItemListView.items[index],
                  isSelected: selectedIndex == index,
                  onTap: () {
                    if (selectedIndex != index) {
                      selectedIndex = index;

                      setState(() {});
                    }
                  },
                ),
        );
      }),
    );
  }
}
