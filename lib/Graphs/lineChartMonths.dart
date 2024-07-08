import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:mobile/Services/database_helper.dart';

class LineChartMonths extends StatefulWidget {
  const LineChartMonths({
    Key? key,
    this.mainLineColor,
  }) : super(key: key);

  final Color? mainLineColor;

  @override
  _LineChartMonthsState createState() => _LineChartMonthsState();
}

class _LineChartMonthsState extends State<LineChartMonths> {
  List<FlSpot> _readBooksPerMonth = [];

  @override
  void initState() {
    super.initState();
    _fetchReadBooksPerMonth();
  }

  Future<void> _fetchReadBooksPerMonth() async {
    final db = DatabaseHelper.instance;
    var res = await db.database.then((db) => db.rawQuery(
        'SELECT strftime("%m", ultimaModifica) as month, COUNT(*) as count FROM libri WHERE pagineLette = pagine AND strftime("%Y", ultimaModifica) = strftime("%Y", "now") GROUP BY month'));

    setState(() {
      _readBooksPerMonth = [];
      // Add missing months from January to the current month with 0 count
      final currentMonth = DateTime.now().month;
      for (int i = 0; i < currentMonth; i++) {
        if (!res.any((row) => int.parse(row['month'] as String) - 1 == i)) {
          _readBooksPerMonth.add(FlSpot(i.toDouble(), 0));
        }
      }
      // Add months with non-zero count
      _readBooksPerMonth.addAll(res.map((row) {
        final count = row['count'] as int;
        final month = int.parse(row['month'] as String) - 1;
        return FlSpot(month.toDouble(), count.toDouble());
      }).toList());
    });
  }

  Widget bottomTitleWidgets(double value, TitleMeta meta) {
    String text;
    switch (value.toInt()) {
      case 0:
        text = 'Gen';
        break;
      case 1:
        text = 'Feb';
        break;
      case 2:
        text = 'Mar';
        break;
      case 3:
        text = 'Apr';
        break;
      case 4:
        text = 'Mag';
        break;
      case 5:
        text = 'Giu';
        break;
      case 6:
        text = 'Lug';
        break;
      case 7:
        text = 'Ago';
        break;
      case 8:
        text = 'Set';
        break;
      case 9:
        text = 'Ott';
        break;
      case 10:
        text = 'Nov';
        break;
      case 11:
        text = 'Dic';
        break;
      default:
        return Container();
    }

    return SideTitleWidget(
      axisSide: meta.axisSide,
      space: 4,
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 10,
          color: Colors.black,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget leftTitleWidgets(double value, TitleMeta meta) {
    const style = TextStyle(
      color: Colors.black,
      fontSize: 12,
    );
    return SideTitleWidget(
      axisSide: meta.axisSide,
      child: Text('${value.toInt()}', style: style),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 2,
      child: Padding(
        padding: const EdgeInsets.only(
          left: 12,
          right: 28,
          top: 22,
          bottom: 12,
        ),
        child: LineChart(
          LineChartData(
            lineTouchData: const LineTouchData(enabled: false),
            lineBarsData: [
              LineChartBarData(
                spots: _readBooksPerMonth,
                isCurved: false,
                barWidth: 4,
                color: widget.mainLineColor ?? Colors.black,
                belowBarData: BarAreaData(
                  show: false,
                ),
                aboveBarData: BarAreaData(
                  show: false,
                ),
                dotData: const FlDotData(
                  show: false,
                ),
              ),
            ],
            minY: 0,
            titlesData: FlTitlesData(
              show: true,
              topTitles: const AxisTitles(
                sideTitles: SideTitles(showTitles: false),
              ),
              rightTitles: const AxisTitles(
                sideTitles: SideTitles(showTitles: false),
              ),
              bottomTitles: AxisTitles(
                axisNameWidget: Padding(
                  padding: const EdgeInsets.only(
                    left: 30,
                  ),
                  child: Text(
                    DateTime.now().year.toString(),
                    style: const TextStyle(
                      fontSize: 14,
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                sideTitles: SideTitles(
                  showTitles: true,
                  reservedSize: 18,
                  interval: 1,
                  getTitlesWidget: bottomTitleWidgets,
                ),
              ),
              leftTitles: AxisTitles(
                axisNameSize: 20,
                axisNameWidget: const Text(
                  'Libri letti',
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 15
                  ),
                ),
                sideTitles: SideTitles(
                  showTitles: true,
                  interval: 1,
                  reservedSize: 15,
                  getTitlesWidget: leftTitleWidgets,
                ),
              ),
            ),
            borderData: FlBorderData(
              show: true,
              border: Border.all(
                color: Colors.black,
              ),
            ),
            gridData: FlGridData(
              show: true,
              drawVerticalLine: false,
              horizontalInterval: 1,
              checkToShowHorizontalLine: (double value) {
                return value == 1 || value == 6 || value == 4 || value == 5;
              },
            ),
          ),
        ),
      ),
    );
  }
}
