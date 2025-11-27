import 'package:flutter/material.dart';
import 'package:responsive_dash_board/widgets/custom_back_ground_container.dart';
import 'package:responsive_dash_board/widgets/income_body.dart';
import 'package:responsive_dash_board/widgets/income_header.dart';

class Income extends StatelessWidget {
  const Income({super.key});

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.all(20.0),
      child: CustomBackGroundContainer(
        widget: AspectRatio(
          aspectRatio: 0.90,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [IncomeHeader(), SizedBox(height: 16), IncomeBody()],
          ),
        ),
      ),
    );
  }
}
