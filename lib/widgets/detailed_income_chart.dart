import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

class DetailedIncomeChart extends StatefulWidget {
  const DetailedIncomeChart({super.key});

  @override
  State<DetailedIncomeChart> createState() => _DetailedIncomeChartState();
}

class _DetailedIncomeChartState extends State<DetailedIncomeChart> {
  int isActive = -1;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: AspectRatio(aspectRatio: 1, child: PieChart(getPieChartData())),
    );
  }

  PieChartData getPieChartData() {
    return PieChartData(
      pieTouchData: PieTouchData(
        enabled: true,
        touchCallback: (flTouchEvent, ieTouchResponse) {
          isActive = ieTouchResponse?.touchedSection?.touchedSectionIndex ?? -1;
          setState(() {});
        },
      ),
      sectionsSpace: 0,
      sections: [
        PieChartSectionData(
          titlePositionPercentageOffset: isActive == 0 ? 1.4 : null,
          title: isActive == 0 ? "Design Service" : "%40",
          titleStyle: const TextStyle(color: Colors.black),
          radius: isActive == 0 ? 60 : 50,
          showTitle: true,
          value: 40,
          color: const Color(0xff208CC8),
        ),
        PieChartSectionData(
          titleStyle: const TextStyle(color: Colors.black),
          titlePositionPercentageOffset: isActive == 1 ? 1.9 : null,
          title: isActive == 1 ? "Design Product" : "%25",
          radius: isActive == 1 ? 60 : 50,
          showTitle: true,
          value: 25,
          color: const Color(0xff4EB7F2),
        ),
        PieChartSectionData(
          titleStyle: const TextStyle(color: Colors.black),
          titlePositionPercentageOffset: isActive == 2 ? 1.4 : null,
          title: isActive == 2 ? "Product Loyality" : "%20",
          radius: isActive == 2 ? 60 : 50,
          showTitle: true,
          value: 20,
          color: const Color(0xff064061),
        ),
        PieChartSectionData(
          titleStyle: const TextStyle(color: Colors.black),
          titlePositionPercentageOffset: isActive == 3 ? 1.4 : null,
          title: isActive == 3 ? "Others" : "%22",
          radius: isActive == 3 ? 60 : 50,
          showTitle: true,
          value: 22,
          color: const Color(0xffE2DECD),
        ),
      ],
    );
  }
}
