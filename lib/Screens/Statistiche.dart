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
    const FlSpot(0, 1),
    const FlSpot(1,3),
    const FlSpot(2,10),
    const FlSpot(3,7),
    const FlSpot(10, 4)
  ];



  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
        backgroundColor: Colors.white,
        leading: const Icon(Icons.book),
        title: const Text('Statistiche', style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
            actions: [Container(
              margin: const EdgeInsets.only(right: 18),
              child: const Icon(Icons.account_circle),
            )]
    ),
      body: ListView(
        children: <Widget>[
          Container(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(padding: const EdgeInsets.only(left:30,top:30),
                child: const Text("Qui puoi dare un'occhiata a tutte le tue statistiche!",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 25),)),
                Container(padding: const EdgeInsets.only(left:10,top:50),
                    child: const Text("Total books read: 4",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 18),)),
                Container(padding: const EdgeInsets.only(left:10,top:50),
                    child: const Text("Average reading time: 14H",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 18),)),
                Container(padding: const EdgeInsets.only(left:30,top:50),
                    child: const Text("Andamento della lettura nel tempo:",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 18),)),

                ],
            )
          ),
          Container(padding: const EdgeInsets.all(10),
            width: double.infinity,
            height: 300,
            child: LineChart(
                LineChartData(borderData: FlBorderData(show: false),lineBarsData: [
                  LineChartBarData(color: Colors.red,spots: chartData)
                ])
            ),
          ),
          const Padding(padding: EdgeInsets.only(left:70,top:50),
              child: Text("Libri letti per ogni categoria:",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 18),)),
          Container(padding: const EdgeInsets.all(10),
            width: double.infinity,
            height: 300,
            child: BarChart(BarChartData(
              titlesData: const FlTitlesData(
                show: true,
                rightTitles: AxisTitles(
                  sideTitles: SideTitles(showTitles: false),
                ),
                topTitles: AxisTitles(
                  sideTitles: SideTitles(showTitles: false),
                ),
                leftTitles: AxisTitles(
                  sideTitles: SideTitles(showTitles: true,reservedSize: 30),
                ),
                bottomTitles: AxisTitles(
                  sideTitles: SideTitles(showTitles: true, getTitlesWidget: getTitles,reservedSize: 38,),
                ),
              ),
                borderData: FlBorderData(
                    border: const Border(
                      top: BorderSide.none,
                      right: BorderSide.none,
                      left: BorderSide(width: 1),
                      bottom: BorderSide(width: 1),
                    )
                ),
                groupsSpace: 10,
                barGroups: [
                  BarChartGroupData(x: 1, barsSpace: 100, barRods: [
                    BarChartRodData(fromY: 0, toY: 14, width: 15, color: Colors.blue),
                  ]),
                  BarChartGroupData(x: 2,barsSpace: 100, barRods: [
                    BarChartRodData(fromY: 0, toY: 10, width: 15, color: Colors.green),
                  ]),
                  BarChartGroupData(x: 3, barRods: [
                    BarChartRodData(fromY: 0, toY: 8, width: 15, color: Colors.yellow),
                  ]),
                  BarChartGroupData(x: 4, barRods: [
                    BarChartRodData(fromY: 0, toY: 4, width: 15, color: Colors.orange),
                  ]),
                  BarChartGroupData(x: 5, barRods: [
                    BarChartRodData(fromY: 0, toY: 3, width: 15, color: Colors.purple),
                  ]),
                  BarChartGroupData(x: 6, barRods: [
                    BarChartRodData(fromY: 0, toY: 6, width: 15, color: Colors.pink),
                  ]),
                  BarChartGroupData(x: 7, barRods: [
                    BarChartRodData(fromY: 0, toY: 9, width: 15, color: Colors.amber),
                  ]),
                  BarChartGroupData(x: 8, barRods: [
                    BarChartRodData(fromY: 0, toY: 11, width: 15, color: Colors.cyanAccent),
                  ]),
                ],
            )
            )
          ),
        ],
      ),
      );
    }
}

Widget getTitles(double value, TitleMeta meta){
  const style = TextStyle(
    color: Colors.black,
    fontWeight: FontWeight.bold,
    fontSize: 8,
  );
  Widget text;
  switch(value.toInt()){
    case 0:
      text = const Text('Fantasy', style: style);
      break;
    case 1:
      text = const Text('Comic', style: style);
      break;
    case 2:
      text = const Text('Adventure', style: style);
      break;
    case 3:
      text = const Text('Thriller', style: style);
      break;
    case 4:
      text = const Text('Kids', style: style);
      break;
    case 5:
      text = const Text('Historical', style: style);
      break;
    case 6:
      text = const Text('Reality', style: style);
      break;
    case 7:
      text = const Text('Novel', style: style);
      break;
    case 8:
      text = const Text('Fable', style: style);
      break;
    default:
      text = const Text('', style: style);
      break;
  }
  return SideTitleWidget(
    axisSide: meta.axisSide,
    space:10,
    child:text,
  );
}

