import 'package:flutter/material.dart';

class Categorie extends StatelessWidget{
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
  int _count = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          backgroundColor: Colors.white,
          leading: const Icon(Icons.book),
          title: const Text('Categorie'),
          actions: [Icon(Icons.account_circle)]
      ),
      body: Column(
          children:[
            Text('Fantasy (4)',
            style: TextStyle(fontSize: 25,fontWeight: FontWeight.bold)),
            Container(
              color: Colors.yellow,
              margin: const EdgeInsets.symmetric(vertical: 10),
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
                        padding: const EdgeInsets.all(90.0),
                        width: 160,
                        color: Colors.red,
                      ),
                    Text('Titolo1',
                    style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold)),],
                  ),
                  SizedBox(width:20),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    textBaseline: TextBaseline.ideographic,
                    children: <Widget>[
                      Container(
                        padding: const EdgeInsets.all(90.0),
                        width: 160,
                        color: Colors.blue,
                      ),
                      Text('Titolo2',
                          style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold)),],
                  ),
                  SizedBox(width:20),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    textBaseline: TextBaseline.ideographic,
                    children: <Widget>[
                      Container(
                        padding: const EdgeInsets.all(90.0),
                        width: 160,
                        color: Colors.green,
                      ),
                      Text('Titolo3',
                          style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold)),],
                  ),
                  SizedBox(width:20),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    textBaseline: TextBaseline.ideographic,
                    children: <Widget>[
                      Container(
                        padding: const EdgeInsets.all(90.0),
                        width: 160,
                        color: Colors.orange,
                      ),
                      Text('Titolo4',
                          style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold)),],
                  ),
                ],
              ),
            ),

            Text('Comedy (2)',
                style: TextStyle(fontSize: 25,fontWeight: FontWeight.bold)),
            Container(
              color: Colors.yellow,
              margin: const EdgeInsets.symmetric(vertical: 10),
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
                        padding: const EdgeInsets.all(90.0),
                        width: 160,
                        color: Colors.red,
                      ),
                      Text('Titolo1',
                          style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold)),],
                  ),
                  SizedBox(width:20),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    textBaseline: TextBaseline.ideographic,
                    children: <Widget>[
                      Container(
                        padding: const EdgeInsets.all(90.0),
                        width: 160,
                        color: Colors.blue,
                      ),
                      Text('Titolo2',
                          style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold)),],
                  ),
                ],
              ),
            ),
          ]),


      floatingActionButton: FloatingActionButton(
        onPressed: () => setState(() => _count++),
        tooltip: 'Increment Counter',
        child: const Icon(Icons.add),
      ),
    );
  }
}
