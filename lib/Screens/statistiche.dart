import 'package:flutter/material.dart';
import 'package:mobile/Graphs/bar_chart_genres.dart';
import 'package:mobile/Graphs/line_chart_months.dart';
import 'package:mobile/Services/database_helper.dart';
import 'package:sqflite/sqflite.dart';

class Statistiche extends StatefulWidget {
  const Statistiche({super.key});

  @override
  State<Statistiche> createState() => _StatisticheState();
}

class _StatisticheState extends State<Statistiche> {
  final db = DatabaseHelper.instance;
  int? nLibriLetti;
  final List<Duration> _totReadingTime = [];
  String avgReadingTime = "0";
  String timeUnit = "";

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

      double somma = 0.0;
      for (var t in _totReadingTime) {
        somma += t.inMinutes;
      }
      if (_totReadingTime.isNotEmpty) {
        if (somma >= 60) {
          if (somma >= 1440) {
            avgReadingTime = (somma / 1440).toStringAsFixed(0);
            timeUnit = "giorni";
          } else {
            avgReadingTime = (somma / 60).toStringAsFixed(0);
              timeUnit = "ore";
          }
        } else {
          avgReadingTime = somma.toStringAsFixed(0);
          timeUnit = "minuti";
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
        children: <Widget>[
          Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                  padding: const EdgeInsets.only(left: 30, top: 30),
                  child: const Text(
                    "Dai un' occhiata a tutte le tue statistiche!",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 25),
                  )),
              const SizedBox(
                height: 40,
              ),
              Row(mainAxisAlignment: MainAxisAlignment.spaceAround, children: [
                Container(
                  decoration: BoxDecoration(
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.2),
                        spreadRadius: 4,
                        blurRadius: 10,
                      ),
                    ],

                    borderRadius: const BorderRadius.all(Radius.circular(15)),
                    color: const Color.fromARGB(255, 248, 228, 215),
                  ),
                  width:200,
                  height: 200,
                  child: Column(children: [
                    Container(
                      alignment: Alignment.center,
                      margin: const EdgeInsets.only(top: 40),
                      child: const Text(
                        "Totale libri letti",
                        style: TextStyle(
                            fontWeight: FontWeight.w600, fontSize: 25),
                      ),
                    ),
                    Container(
                      margin: const EdgeInsets.only(top: 20),
                      child: Text(
                        "$nLibriLetti",
                        style: const TextStyle(
                            fontWeight: FontWeight.w600, fontSize: 70),
                      ),
                    ),
                  ]),
                ),
                Container(
                  decoration: BoxDecoration(
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.2),
                        spreadRadius: 4,
                        blurRadius: 10,
                      ),
                    ],
                    borderRadius: const BorderRadius.all(Radius.circular(15)),
                    color: const Color.fromARGB(255, 248, 228, 215),
                  ),
                  width: 200,
                  height: 200,
                  child: Column(children: [
                    Container(
                      alignment: Alignment.center,
                      margin: const EdgeInsets.only(top: 25),
                      child: const Text(
                        textAlign: TextAlign.center,
                        "Tempo di lettura medio",
                        style: TextStyle(
                            fontWeight: FontWeight.w600, fontSize: 25),
                      ),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          avgReadingTime,
                          style: const TextStyle(
                              fontWeight: FontWeight.w600, fontSize: 70),
                        ),
                        const SizedBox(width: 6,),
                        Container(
                          margin: const EdgeInsets.only(top: 30),
                          child: Text(
                              timeUnit,
                            style: const TextStyle(
                                fontWeight: FontWeight.w600, fontSize: 15),
                          ),
                        ),
                      ],
                    ),
                  ]),
                ),
              ]),
            ],
          ),
          Container(
              padding: const EdgeInsets.only(left: 0, top: 50),
              child:  Column(
                children: [
                  Text(
                    "Andamento della lettura nel tempo:",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                  ),
                  Container(height:400,
                      child: LineChartMonths(mainLineColor: Colors.red)),
                ],
              )),
          Container(
            padding: const EdgeInsets.all(10),
            width: double.infinity,
            height: 500,
            child: Column(
              children: [
                Text(
                  "Libri per categoria:",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                ),
                SizedBox(
                  height: 15,
                ),
                BarChartGenres(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
