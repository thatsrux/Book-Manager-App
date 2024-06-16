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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          backgroundColor: Colors.white,
          leading: const Icon(Icons.book),
          title: const Text('Categorie', style: TextStyle(fontWeight: FontWeight.bold)),
          centerTitle: true,
          actions: const [Icon(Icons.account_circle)]
      ),
      body: ListView(
          children:[
            const Text('Fantasy (4)',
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
                    const Text('Titolo1',
                    style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold)),],
                  ),
                  const SizedBox(width:20),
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
                      const Text('Titolo2',
                          style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold)),],
                  ),
                  const SizedBox(width:20),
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
                      const Text('Titolo3',
                          style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold)),],
                  ),
                  const SizedBox(width:20),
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
                      const Text('Titolo4',
                          style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold)),],
                  ),
                ],
              ),
            ),

            const Text('Comedy (2)',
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
                      const Text('Titolo1',
                          style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold)),],
                  ),
                  const SizedBox(width:20),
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
                      const Text('Titolo2',
                          style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold)),],
                  ),
                ],
              ),
            ),
            const Text('Adventure (6)',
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
                      const Text('Titolo1',
                          style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold)),],
                  ),
                  const SizedBox(width:20),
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
                      const Text('Titolo2',
                          style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold)),],
                  ),
                  const SizedBox(width:20),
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
                      const Text('Titolo3',
                          style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold)),],
                  ),
                  const SizedBox(width:20),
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
                      const Text('Titolo4',
                          style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold)),],
                  ),
                  const SizedBox(width:20),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    textBaseline: TextBaseline.ideographic,
                    children: <Widget>[
                      Container(
                        padding: const EdgeInsets.all(90.0),
                        width: 160,
                        color: Colors.pink,
                      ),
                      const Text('Titolo5',
                          style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold)),],
                  ),
                  const SizedBox(width:20),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    textBaseline: TextBaseline.ideographic,
                    children: <Widget>[
                      Container(
                        padding: const EdgeInsets.all(90.0),
                        width: 160,
                        color: Colors.cyanAccent,
                      ),
                      const Text('Titolo6',
                          style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold)),],
                  ),
                  const SizedBox(width:20),
                ],
              ),
            ),
          ]),
    );
  }
}
