import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

class Statistiche extends StatelessWidget{
  final theme;
  const Statistiche(this.theme, {super.key});

  @override
  Widget build(BuildContext context) {
    return const ScaffoldStatistiche();
  }
}


class ScaffoldStatistiche extends StatefulWidget {
  const ScaffoldStatistiche({super.key});

  @override
  State<ScaffoldStatistiche> createState() => _ScaffoldStatisticheState();
}

class _ScaffoldStatisticheState extends State<ScaffoldStatistiche> {


  List<FlSpot> chartData = [
    FlSpot(0, 1),
    FlSpot(1,3),
    FlSpot(2,10),
    FlSpot(3,7),
    FlSpot(10, 4)
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
        backgroundColor: Colors.white,
        leading: const Icon(Icons.book),
    title: const Text('Statistiche'),
    actions: const [Icon(Icons.account_circle)]
    ),
      body: SingleChildScrollView(
      child:
      Column(
        children: <Widget>[
          Text('Total books read: 4'),
          SizedBox(height: 100),
          Text('Average reading time: 14H'),
          SizedBox(height: 100),
          Container(padding: const EdgeInsets.all(10),
            width: double.infinity,
            height: 300,
            child: LineChart(
                LineChartData(borderData: FlBorderData(show: false),lineBarsData: [
                  LineChartBarData(color: Colors.red,spots: chartData)
                ])
            ),
          ),
          Container(padding: const EdgeInsets.all(10),
            width: double.infinity,
            height: 300,
            child: LineChart(
                LineChartData(borderData: FlBorderData(show: false),lineBarsData: [
                  LineChartBarData(color: Colors.red,spots: chartData)
                ])
            ),),
        ],
      ),
      )
    );
    }
}

