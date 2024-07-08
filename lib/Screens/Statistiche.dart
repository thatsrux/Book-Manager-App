import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:mobile/Graphs/linechart.dart';
import 'package:mobile/Services/database_helper.dart';
import 'package:sqflite/sqflite.dart';
import '../DataModel/libro.dart';
import 'dart:math';

class Statistiche extends StatelessWidget {
  const Statistiche({super.key});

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
  final db = DatabaseHelper.instance;
  final List<String> _categorie = [];
  List<Libro> _libri = [];
  var nLibriLetti;
  List<int> _pagesReadPerDay = [4, 2, 3, 4, 4, 2, 1];
  List<Duration> _totReadingTime = [];
  var avgReadingTime;

  @override
  void initState() {
    super.initState();
    _fetchCategorie();
    _fetchLibri();
    _fetchTotalBooksRead();
    _fetchAverageReadingTime();
  }

  Future<void> _fetchCategorie() async {
    final db = DatabaseHelper.instance;
    final List<Map<String, dynamic>> maps =
        await db.database.then((db) => db.query('libri', columns: ['genere']));

    setState(() {
      for (var map in maps) {
        final categories = map['genere'].split(',');
        categories.forEach((category) {
          if (!_categorie.contains(category.trim())) {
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

  Future<void> _fetchTotalBooksRead() async {
    final db = DatabaseHelper.instance;
    var res = await db.database.then((db) =>
        db.rawQuery('SELECT COUNT(*) FROM libri WHERE pagineLette = pagine'));

    setState(() {
      nLibriLetti = Sqflite.firstIntValue(res) ?? 0;
    });
  }

  Future<void> _fetchAverageReadingTime() async {
    final db = DatabaseHelper.instance;
    var res = await db.database.then((db) => db.query('libri',
        where: 'pagineLette = pagine',
        columns: ['dataAggiunta', 'ultimaModifica']));

    setState(() {
      for (var row in res) {
        final dataAggiunta = row['dataAggiunta'] as String;
        final dataFine = row['ultimaModifica'] as String;
        final totTime =
            DateTime.parse(dataFine).difference(DateTime.parse(dataAggiunta));
        _totReadingTime.add(totTime);
      }
      print(_totReadingTime);

      var somma = 0.0;
      for (var t in _totReadingTime) {
        somma += t.inMinutes;
      }
      if (_totReadingTime.length != 0) {
        avgReadingTime =
            (somma / _totReadingTime.length).toDouble().toStringAsFixed(2);
      } else
        avgReadingTime = 0;
    });
  }



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          backgroundColor: Colors.white,
          leading: const Icon(Icons.book),
          title: const Text('Statistiche',
              style: TextStyle(fontWeight: FontWeight.bold)),
          centerTitle: true,
          actions: [
            Container(
              margin: const EdgeInsets.only(right: 18),
              child: const Icon(Icons.account_circle),
            )
          ]),
      body: ListView(
        children: <Widget>[
          Container(
              child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                  padding: const EdgeInsets.only(left: 30, top: 30),
                  child: Text(
                    "Qui puoi dare un'occhiata a tutte le tue statistiche!",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 25),
                  )),
              Container(
                  padding: const EdgeInsets.only(left: 10, top: 50),
                  child: Text(
                    "Total books read: $nLibriLetti",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                  )),
              Container(
                  padding: const EdgeInsets.only(left: 10, top: 50),
                  child: Text(
                    "Tempo di lettura medio: ${avgReadingTime} minuti",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                  )),
              Container(
                  padding: const EdgeInsets.only(left: 30, top: 50),
                  child: Text(
                    "Andamento della lettura nel tempo:",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                  )),
            ],
          )),
          LineChartSample4(),
          Padding(
              padding: EdgeInsets.only(left: 70, top: 50),
              child: Text(
                "Libri letti per ogni categoria",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
              )),
          Container(
            padding: const EdgeInsets.all(10),
            width: double.infinity,
            height: 300,
            child: BarChart(
              BarChartData(
                borderData: FlBorderData(
                  show: true,
                  border: Border(
                    bottom: BorderSide(color: Colors.grey, width: 5),
                  ),
                ),
                barTouchData: BarTouchData(
                  enabled: false,
                  touchTooltipData: BarTouchTooltipData(
                    getTooltipColor: (group) => Colors.white,
                    tooltipPadding: EdgeInsets.only(left: 5, right: 5),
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
                maxY: 12,
                gridData: FlGridData(show: false),
                backgroundColor: Color.fromARGB(255, 248, 228, 215),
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
          ),
        ],
      ),
    );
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
}
