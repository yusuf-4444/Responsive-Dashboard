import 'package:flutter/material.dart';
import 'package:responsive_dash_board/core/utils/app_styles.dart';

class RangeOptions extends StatelessWidget {
  const RangeOptions({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: const Color(0xffF1F1F1)),
        borderRadius: BorderRadius.circular(10),
      ),
      child: const Padding(
        padding: EdgeInsets.all(8.0),
        child: Row(
          children: [
            Text("Monthly", style: AppStyles.styleMedium16),
            SizedBox(width: 16),
            Icon(Icons.keyboard_arrow_down, color: Color(0xff064061), size: 30),
          ],
        ),
      ),
    );
  }
}
