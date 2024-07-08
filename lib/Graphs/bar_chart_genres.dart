import 'dart:math';

import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:mobile/DataModel/libro.dart';
import 'package:mobile/Services/database_helper.dart';

class BarChartGenres extends StatefulWidget {
  const BarChartGenres({
    super.key,
    this.mainLineColor,
  });

  final Color? mainLineColor;

  @override
  State<BarChartGenres> createState() => _BarChartGenresState();
}

class _BarChartGenresState extends State<BarChartGenres> {
  final List<String> _categorie = [];
  List<Libro> _libri = [];

  @override
  void initState() {
    super.initState();
    _fetchCategorie();
    _fetchLibri();
  }

  Future<void> _fetchCategorie() async {
    final db = DatabaseHelper.instance;
    final List<Map<String, dynamic>> maps =
        await db.database.then((db) => db.query('libri', columns: ['genere']));

    setState(() {
      for (var map in maps) {
        final categories = map['genere'].split(',');
        categories.forEach((category) {
          if (!_categorie.contains(category.trim()) && category != "") {
            _categorie.add(category.trim());
          }
        });
      }
    });
  }

  Future<void> _fetchLibri() async {
    final db = DatabaseHelper.instance;
    final List<Map<String, dynamic>> maps =
        await db.database.then((db) => db.query('libri', orderBy: 'id DESC'));

    setState(() {
      _libri = List.generate(maps.length, (i) {
        final id = maps[i]['id'];
        final titolo = maps[i]['titolo'];
        final autore = maps[i]['autore'];
        final copertina = maps[i]['copertina'];
        final pagine = maps[i]['pagine'];
        final pagineLette = maps[i]['pagineLette'];
        final genere = maps[i]['genere'];
        final paroleChiave = maps[i]['paroleChiave'];
        final recensione = maps[i]['recensione'];
        final ultimaModifica = maps[i]['ultimaModifica'];
        final dataAggiunta = maps[i]['dataAggiunta'];
        return Libro(
          id: id as int,
          titolo: titolo as String,
          autore: autore as String,
          copertina: copertina != null ? copertina as String : "",
          pagine: pagine as int,
          pagineLette: pagineLette as int,
          genere: genere != null ? genere as String : "",
          paroleChiave: paroleChiave != null ? paroleChiave as String : "",
          recensione: recensione != null ? recensione as String : "",
          ultimaModifica: DateTime.parse(ultimaModifica as String),
          dataAggiunta: DateTime.parse(dataAggiunta as String),
        );
      });
    });
  }

  List<BarChartGroupData> _buildBarGroups() {
    int size = 0;
    if (_categorie.length > 6) {
      size = 10;
    } else {
      size = _categorie.length;
    }
    return List.generate(size, (index) {
      return BarChartGroupData(
        x: index,
        barRods: [
          BarChartRodData(
            toY: _libri
                .where((libro) => libro.genere!.contains(_categorie[index]))
                .length
                .toDouble(),
            color: Colors.primaries[Random().nextInt(Colors.primaries.length)],
          ),
        ],
        showingTooltipIndicators: [0],
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: BarChart(
        BarChartData(
          borderData: FlBorderData(
            show: true,
            border: const Border(
              bottom: BorderSide(color: Colors.grey, width: 5),
            ),
          ),
          barTouchData: BarTouchData(
            enabled: false,
            touchTooltipData: BarTouchTooltipData(
              getTooltipColor: (group) => Colors.white,
              tooltipPadding: const EdgeInsets.only(left: 5, right: 5),
              tooltipMargin: 8,
              getTooltipItem: (
                BarChartGroupData group,
                int groupIndex,
                BarChartRodData rod,
                int rodIndex,
              ) {
                return BarTooltipItem(
                  rod.toY.round().toString(),
                  const TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                  ),
                );
              },
            ),
          ),
          alignment: BarChartAlignment.spaceAround,
          maxY: 15,
          gridData: const FlGridData(show: true,drawVerticalLine:false,drawHorizontalLine: true,horizontalInterval: 2),
          backgroundColor: const Color.fromARGB(255, 248, 228, 215),
          barGroups: _buildBarGroups(),
          titlesData: FlTitlesData(
            show: true,
            bottomTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                getTitlesWidget: (value, meta) {
                  final index = value.toInt();
                  return RotatedBox(
                    quarterTurns: -1,
                    child: Container(
                      padding: const EdgeInsets.only(right: 8),
                      child: Text(
                        textAlign: TextAlign.end,
                        softWrap: true,
                        index >= 0 && index < _categorie.length
                            ? _categorie[index]
                            : 'Altro',
                        style: const TextStyle(
                          //overflow: TextOverflow.ellipsis,
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                    ),
                  );
                },
                reservedSize: 120,
              ),
            ),
            leftTitles: const AxisTitles(
              sideTitles: SideTitles(showTitles: false),
            ),
            topTitles: const AxisTitles(
              sideTitles: SideTitles(showTitles: false),
            ),
            rightTitles: const AxisTitles(
              sideTitles: SideTitles(showTitles: false),
            ),
          ),
        ),
      ),
    );
  }
}
