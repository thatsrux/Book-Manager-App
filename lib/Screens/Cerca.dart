import 'package:flutter/material.dart';

import '../DataModel/libro.dart';
import '../Services/database_helper.dart';

class Cerca extends StatelessWidget {
  const Cerca({super.key});

  @override
  Widget build(BuildContext context) {
    return CercaScreen();
  }
}

class CercaScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: ListFilter(),
      theme: ThemeData(
        // Set the app's primary theme color
        primarySwatch: Colors.green,
      ),
      debugShowCheckedModeBanner: false,
    );
  }
}

class Product {
  final String name;
  final double price;
  final String category;

  Product({required this.name, required this.price, required this.category});
}

class ListFilter extends StatefulWidget {
  @override
  _ListFilterState createState() => _ListFilterState();
}

class _ListFilterState extends State<ListFilter> {
  List<Libro> _libri = [];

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
        return Libro(
            id: id as int,
            titolo: titolo as String,
            autore: autore as String,
            copertina: copertina != null ? copertina as String : "",
            pagine: pagine as int,
            pagineLette: pagineLette as int,
            genere: genere != null ? genere as String : "",
            paroleChiave: paroleChiave != null ? paroleChiave as String : "",
            recensione: recensione != null ? recensione as String : "");
      });
    });
  }

  String filterPrice = "";
  List<Libro> filteredProducts = [];

  @override
  void initState() {
    // Initialize the filtered
    // list with all products
    super.initState();
    initLibri();
  }

  void initLibri() async {
    await _fetchLibri();
    filterProductsByPrice("");
  }

  // Function to filter products by price
  void filterProductsByPrice(String price) {
    setState(() {
      print("prezzo è " + price);
      if (price.isEmpty) print("napoli");
      filterPrice = price;
      // Use the 'where' method to
      // filter products by price
      if (filterPrice.isEmpty) {
        filteredProducts = _libri;
        print(filteredProducts[0].titolo);
      } else {
        filteredProducts = _libri
            .where((product) => product.autore.contains(filterPrice))
            .toList();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Product Filter App'),
      ),
      body: SingleChildScrollView(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              // Text input field for price filtering
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: TextField(
                  decoration: InputDecoration(labelText: 'Filter by Price'),
                  // Call the filtering function
                  // on text change
                  onChanged: filterProductsByPrice,
                ),
              ),
              Text(
                'Filtered Products',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 10),
              for (var product in filteredProducts)
                _buildProductCard(product, context),
            ],
          ),
        ),
      ),
    );
  }

  // Function to build a product card
  Widget _buildProductCard(Libro product, BuildContext context) {
    return Card(
      elevation: 5,
      margin: EdgeInsets.symmetric(vertical: 10, horizontal: 20),
      child: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(
              product.titolo,
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 5),
            Text(
              'Price: Rs.${product.autore}',
              style: TextStyle(fontSize: 16, color: Colors.green),
            ),
            SizedBox(height: 5),
            Text(
              'Category: ${product.genere}',
              style: TextStyle(fontSize: 16, color: Colors.blue),
            ),
          ],
        ),
      ),
    );
  }
}
