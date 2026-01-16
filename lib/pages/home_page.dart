import 'package:bar_charts_fl_chart/widgets/custom_bar_widget.dart';
import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
   List<double> weeklySummary=[
    4.40,
    5.60,
    7.68,
    20.45,
    100.20,
    88.06,
    90.20
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SizedBox.expand(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(
              width: 400,
              height: 400,
              child: CustomBarWidget(weeklySummary: weeklySummary,),
              ),
          ],
        ),
      ),
    );
  }
}