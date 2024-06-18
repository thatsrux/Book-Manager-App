import 'package:flutter/material.dart';

class Categorie extends StatelessWidget {
  final theme;
  const Categorie(this.theme, {super.key});

  @override
  Widget build(BuildContext context) {
    return const ScaffoldCategorie();
  }
}

class ScaffoldCategorie extends StatefulWidget {
  const ScaffoldCategorie({super.key});

  @override
  State<ScaffoldCategorie> createState() => _ScaffoldCategorieState();
}

class _ScaffoldCategorieState extends State<ScaffoldCategorie> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          backgroundColor: Colors.white,
          leading: const Icon(Icons.book),
          title: const Text('Categorie',
              style: TextStyle(fontWeight: FontWeight.bold)),
          centerTitle: true,
          actions: [Container(
            margin: const EdgeInsets.only(right: 18),
            child: const Icon(Icons.account_circle),
          )]),
      body: ListView(children: [
        Container(
            padding: const EdgeInsets.only(left: 30, top: 30, bottom: 30),
            child: const Text(
              "Ecco a te le nostre\n   Categorie principali!",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 25),
            )),
        Container(
            padding: const EdgeInsets.only(left: 20),
            child: const Text(
              "Fantasy (4)",
              style: TextStyle(fontWeight: FontWeight.normal, fontSize: 25),
            )),
        Container(
          color: Colors.yellow,
          margin: const EdgeInsets.symmetric(vertical: 1),
          height: 200,
          child: ListView(
            scrollDirection: Axis.horizontal,
            children: <Widget>[
              Column(
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.center,
                textBaseline: TextBaseline.ideographic,
                children: <Widget>[
                  Container(
                    padding: const EdgeInsets.only(left: 30),
                    child: Column(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: <Widget>[
                          Container(
                              padding: const EdgeInsets.all(90.0),
                              width: 160,
                              color: Colors.red),
                          const Text('Titolo1',
                              style: TextStyle(
                                  fontSize: 12, fontWeight: FontWeight.bold)),
                        ]),
                  )
                ],
              ),
              Column(
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.center,
                textBaseline: TextBaseline.ideographic,
                children: <Widget>[
                  Container(
                    padding: const EdgeInsets.only(left: 30),
                    child: Column(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: <Widget>[
                          Container(
                              padding: const EdgeInsets.all(90.0),
                              width: 160,
                              color: Colors.blue),
                          const Text('Titolo2',
                              style: TextStyle(
                                  fontSize: 12, fontWeight: FontWeight.bold)),
                        ]),
                  )
                ],
              ),
              Column(
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.center,
                textBaseline: TextBaseline.ideographic,
                children: <Widget>[
                  Container(
                    padding: const EdgeInsets.only(left: 30),
                    child: Column(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: <Widget>[
                          Container(
                              padding: const EdgeInsets.all(90.0),
                              width: 160,
                              color: Colors.green),
                          const Text('Titolo3',
                              style: TextStyle(
                                  fontSize: 12, fontWeight: FontWeight.bold)),
                        ]),
                  )
                ],
              ),
              Column(
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.center,
                textBaseline: TextBaseline.ideographic,
                children: <Widget>[
                  Container(
                    padding: const EdgeInsets.only(left: 30, right:30),
                    child: Column(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: <Widget>[
                          Container(
                              padding: const EdgeInsets.all(90.0),
                              width: 160,
                              color: Colors.pink),
                          const Text('Titolo4',
                              style: TextStyle(
                                  fontSize: 12, fontWeight: FontWeight.bold)),
                        ]),
                  )
                ],
              ),
            ],
          ),
        ),
        Container(
            padding: const EdgeInsets.only(left: 20),
            child: const Text(
              "Comedy (2)",
              style: TextStyle(fontWeight: FontWeight.normal, fontSize: 25),
            )),
        Container(
          color: Colors.yellow,
          margin: const EdgeInsets.symmetric(vertical: 1),
          height: 200,
          child: ListView(
            scrollDirection: Axis.horizontal,
            children: <Widget>[
              Column(
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.center,
                textBaseline: TextBaseline.ideographic,
                children: <Widget>[
                  Container(
                    padding: const EdgeInsets.only(left: 30),
                    child: Column(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: <Widget>[
                          Container(
                              padding: const EdgeInsets.all(90.0),
                              width: 160,
                              color: Colors.red),
                          const Text('Titolo1',
                              style: TextStyle(
                                  fontSize: 12, fontWeight: FontWeight.bold)),
                        ]),
                  )
                ],
              ),
              Column(
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.center,
                textBaseline: TextBaseline.ideographic,
                children: <Widget>[
                  Container(
                    padding: const EdgeInsets.only(left: 30),
                    child: Column(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: <Widget>[
                          Container(
                              padding: const EdgeInsets.all(90.0),
                              width: 160,
                              color: Colors.blue),
                          const Text('Titolo2',
                              style: TextStyle(
                                  fontSize: 12, fontWeight: FontWeight.bold)),
                        ]),
                  )
                ],
              ),
            ],
          ),
        ),
        Container(
            padding: const EdgeInsets.only(left: 20),
            child: const Text(
              "Adventure (6)",
              style: TextStyle(fontWeight: FontWeight.normal, fontSize: 25),
            )),
        Container(
          color: Colors.yellow,
          margin: const EdgeInsets.symmetric(vertical: 1),
          height: 200,
          child: ListView(
            scrollDirection: Axis.horizontal,
            children: <Widget>[
              Column(
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.center,
                textBaseline: TextBaseline.ideographic,
                children: <Widget>[
                  Container(
                    padding: const EdgeInsets.only(left: 30),
                    child: Column(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: <Widget>[
                          Container(
                              padding: const EdgeInsets.all(90.0),
                              width: 160,
                              color: Colors.red),
                          const Text('Titolo1',
                              style: TextStyle(
                                  fontSize: 12, fontWeight: FontWeight.bold)),
                        ]),
                  )
                ],
              ),
              Column(
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.center,
                textBaseline: TextBaseline.ideographic,
                children: <Widget>[
                  Container(
                    padding: const EdgeInsets.only(left: 30),
                    child: Column(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: <Widget>[
                          Container(
                              padding: const EdgeInsets.all(90.0),
                              width: 160,
                              color: Colors.blue),
                          const Text('Titolo2',
                              style: TextStyle(
                                  fontSize: 12, fontWeight: FontWeight.bold)),
                        ]),
                  )
                ],
              ),
              Column(
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.center,
                textBaseline: TextBaseline.ideographic,
                children: <Widget>[
                  Container(
                    padding: const EdgeInsets.only(left: 30),
                    child: Column(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: <Widget>[
                          Container(
                              padding: const EdgeInsets.all(90.0),
                              width: 160,
                              color: Colors.green),
                          const Text('Titolo3',
                              style: TextStyle(
                                  fontSize: 12, fontWeight: FontWeight.bold)),
                        ]),
                  )
                ],
              ),
              Column(
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.center,
                textBaseline: TextBaseline.ideographic,
                children: <Widget>[
                  Container(
                    padding: const EdgeInsets.only(left: 30),
                    child: Column(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: <Widget>[
                          Container(
                              padding: const EdgeInsets.all(90.0),
                              width: 160,
                              color: Colors.pink),
                          const Text('Titolo4',
                              style: TextStyle(
                                  fontSize: 12, fontWeight: FontWeight.bold)),
                        ]),
                  )
                ],
              ),
              Column(
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.center,
                textBaseline: TextBaseline.ideographic,
                children: <Widget>[
                  Container(
                    padding: const EdgeInsets.only(left: 30),
                    child: Column(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: <Widget>[
                          Container(
                              padding: const EdgeInsets.all(90.0),
                              width: 160,
                              color: Colors.orange),
                          const Text('Titolo5',
                              style: TextStyle(
                                  fontSize: 12, fontWeight: FontWeight.bold)),
                        ]),
                  )
                ],
              ),
              Column(
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.center,
                textBaseline: TextBaseline.ideographic,
                children: <Widget>[
                  Container(
                    padding: const EdgeInsets.only(left: 30),
                    child: Column(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: <Widget>[
                          Container(
                              padding: const EdgeInsets.all(90.0),
                              width: 160,
                              color: Colors.cyan),
                          const Text('Titolo6',
                              style: TextStyle(
                                  fontSize: 12, fontWeight: FontWeight.bold)),
                        ]),
                  )
                ],
              ),
            ],
          ),
        ),
      ]),
    );
  }
}
