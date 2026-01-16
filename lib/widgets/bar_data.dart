import 'package:bar_charts_fl_chart/widgets/individual_bar.dart';

class BarData {
  final double sunAmt;
  final double monAmt;
  final double tueAmt;
  final double wedAmt;
  final double thursAmt;
  final double friAmt;
  final double satAmt;

  BarData({
    required this.sunAmt,
    required this.monAmt,
    required this.tueAmt,
    required this.wedAmt,
    required this.thursAmt,
    required this.friAmt,
    required this.satAmt
  });

  List<IndividualBar> barData=[];

  void initializaBardata() {
    barData=[
      IndividualBar(x: 0, y: sunAmt),
      IndividualBar(x: 0, y: monAmt),
      IndividualBar(x: 0, y: tueAmt),
      IndividualBar(x: 0, y: wedAmt),
      IndividualBar(x: 0, y: thursAmt),
      IndividualBar(x: 0, y: friAmt),
      IndividualBar(x: 0, y: satAmt),
    ];
  }
}