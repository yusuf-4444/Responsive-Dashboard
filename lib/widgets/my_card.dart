import 'package:flutter/material.dart';
import 'package:responsive_dash_board/core/utils/app_styles.dart';
import 'package:responsive_dash_board/widgets/custom_back_ground_container.dart';
import 'package:responsive_dash_board/widgets/dots_indicator.dart';
import 'package:responsive_dash_board/widgets/my_cards_page_view.dart';
import 'package:responsive_dash_board/widgets/transaction_history.dart';

class MyCard extends StatefulWidget {
  const MyCard({super.key});

  @override
  State<MyCard> createState() => _MyCardState();
}

class _MyCardState extends State<MyCard> {
  late PageController pageController;
  int currentIndex = 0;

  @override
  void initState() {
    pageController = PageController();
    pageController.addListener(() {
      currentIndex = pageController.page!.round();
      setState(() {});
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: CustomBackGroundContainer(
        widget: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("My Card", style: AppStyles.styleSemiBold20),
            const SizedBox(height: 20),
            MyCardsPageView(pageController: pageController),
            const SizedBox(height: 19),
            DotsIndicator(currentIndex: currentIndex),
            const SizedBox(height: 20),
            const TransactionsHistory(),
          ],
        ),
      ),
    );
  }
}
