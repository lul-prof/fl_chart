import 'package:bar_charts_fl_chart/widgets/bar_data.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

class CustomBarWidget extends StatelessWidget {
  final List weeklySummary;
  const CustomBarWidget({super.key,required this.weeklySummary});

  

  @override
  Widget build(BuildContext context) {
    BarData myBarData=BarData(
      sunAmt: weeklySummary[0], 
      monAmt: weeklySummary[1], 
      tueAmt: weeklySummary[2], 
      wedAmt: weeklySummary[3], 
      thursAmt: weeklySummary[4], 
      friAmt: weeklySummary[5], 
      satAmt: weeklySummary[6]
      );
      myBarData.initializaBardata();
    return Card(
      
      child: BarChart(
        duration: Duration(seconds: 1),
        curve: Curves.linear,
        BarChartData(
          maxY: 120,
          minY: 0,
          barGroups: myBarData.barData
          .map(
            (data)=>BarChartGroupData(
            x: data.x,
            barRods: [
              BarChartRodData(
                toY: data.y,
                width: 22.0,
                borderRadius: BorderRadius.circular(3.0),
                gradient: LinearGradient(colors: [
                  Colors.greenAccent,
                  Colors.green
                ],),
                )
            ]
            ),
            ).toList()
         

        ),
        ),
    );
  }
  
 
  
 
}