import 'package:flutter/cupertino.dart';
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
  String? avgReadingTime;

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

      var somma = 0.0;
      for (var t in _totReadingTime) {
        somma += t.inMinutes;
      }
      if (_totReadingTime.isNotEmpty) {
        if (somma >= 60) {
          if (somma >= 1440) {
            avgReadingTime = "${(somma / 1440).toStringAsFixed(0)} giorni";
          } else {
            avgReadingTime = "${(somma / 60).toStringAsFixed(0)} ore";
          }
        } else {
          avgReadingTime = "${somma.toStringAsFixed(0)} minuti";
        }
      } else {
        avgReadingTime = "0";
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
              SizedBox(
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

                    borderRadius: BorderRadius.all(Radius.circular(15)),
                    color: Color.fromARGB(255, 248, 228, 215),
                  ),
                  width: 200,
                  height: 200,
                  child: Column(children: [
                    Container(
                      alignment: Alignment.center,
                      margin: EdgeInsets.only(top: 40),
                      child: Text(
                        "Totale libri letti",
                        style: const TextStyle(
                            fontWeight: FontWeight.w600, fontSize: 25),
                      ),
                    ),
                    Container(
                      margin: EdgeInsets.only(top: 20),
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
                    borderRadius: BorderRadius.all(Radius.circular(15)),
                    color: Color.fromARGB(255, 248, 228, 215),
                  ),
                  width: 200,
                  height: 200,
                  child: Column(children: [
                    Container(
                      alignment: Alignment.center,
                      margin: EdgeInsets.only(top: 25),
                      child: Text(
                        textAlign: TextAlign.center,
                        "Tempo di lettura medio",
                        style: const TextStyle(
                            fontWeight: FontWeight.w600, fontSize: 25),
                      ),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "${avgReadingTime!.split(' ')[0]}",
                          style: const TextStyle(
                              fontWeight: FontWeight.w600, fontSize: 70),
                        ),
                        SizedBox(width: 6,),
                        Container(
                          margin: EdgeInsets.only(top: 30),
                          child: Text(
                            "${avgReadingTime!.split(' ')[1]}",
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
              child: Column(
                children: [
                  Text(
                    "Andamento della lettura nel tempo:",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                  ),
                  const LineChartMonths(mainLineColor: Colors.red),
                ],
              )),
          Container(
            padding: const EdgeInsets.all(10),
            width: double.infinity,
            height: 300,
            child: Column(
              children: [
                Text(
                  "Libri per categoria:",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                ),
                SizedBox(
                  height: 15,
                ),
                const BarChartGenres(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
