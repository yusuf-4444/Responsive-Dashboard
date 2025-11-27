import 'package:flutter/material.dart';
import 'package:responsive_dash_board/core/utils/app_styles.dart';

class QuickInvoiceHeader extends StatelessWidget {
  const QuickInvoiceHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Text("Quick Invoice", style: AppStyles.styleSemiBold20),
        const Spacer(),
        IconButton(
          onPressed: () {},
          icon: const Icon(Icons.add, color: Color(0xff4EB7F2), size: 18),
        ),
      ],
    );
  }
}
