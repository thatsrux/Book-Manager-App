import 'package:flutter/material.dart';
import 'package:mobile/Graphs/barChartGenres.dart';
import 'package:mobile/Graphs/lineChartMonths.dart';
import 'package:mobile/Services/database_helper.dart';
import 'package:sqflite/sqflite.dart';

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
  var nLibriLetti;
  final List<Duration> _totReadingTime = [];
  var avgReadingTime;

  @override
  void initState() {
    super.initState();
    _fetchTotalBooksRead();
    _fetchAverageReadingTime();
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
        if (somma >= 60) {
          if (somma >= 1440) {
            avgReadingTime = (somma / 1440).toStringAsFixed(0) + " giorni";
          } else {
            avgReadingTime = (somma / 60).toStringAsFixed(0) + " ore";
          }
        } else {
          avgReadingTime = somma.toStringAsFixed(0) + " minuti";
        }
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
                    "Tempo di lettura medio: $avgReadingTime",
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
          LineChartMonths(),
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
            child: BarChartGenres(),
            ),
        ],
      ),
    );
  }

  }
