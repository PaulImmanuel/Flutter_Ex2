import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Fruit Shopping',
      home: Scaffold(
        appBar: AppBar(
          title: const Text(
            'Fruit Shop',
            style: TextStyle(
              fontSize: 20,
              letterSpacing: 12,
            ),
          ),
          backgroundColor: const Color.fromARGB(255, 240, 189, 206),
        ),
        body: ListView(
          children: const [
            MyListItem(
              fruitname: 'Apple',
              imageurl: 'assets/images/apple.jpg',
              price: 200.0,
            ),
            MyListItem(
              fruitname: 'StrawBerry',
              imageurl: 'assets/images/strawberry.jpg',
              price: 600.0,
            ),
            MyListItem(
              fruitname: 'Mango',
              imageurl: 'assets/images/mango.jpg',
              price: 400.0,
            ),
            MyListItem(
              fruitname: 'Cherry',
              imageurl: 'assets/images/cherry.jpg',
              price: 470.0,
            ),
            MyListItem(
              fruitname: 'Orange',
              imageurl: 'assets/images/orange.jpg',
              price: 350.0,
            ),
          ],
        ),
      ),
    );
  }
}

class MyListItem extends StatelessWidget {
  final String fruitname;
  final String imageurl;
  final double price;

  const MyListItem({
    super.key,
    required this.fruitname,
    required this.imageurl,
    required this.price,
  });

  @override
  Widget build(BuildContext context) {
    // ✅ Moved NumberFormat here to avoid static final errors
    final inrFormat =
        NumberFormat.currency(locale: 'en_IN', symbol: '₹', decimalDigits: 2);

    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: const BorderSide(color: Colors.grey, width: 0.5),
      ),
      elevation: 1,
      color: Colors.white,
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            color: Colors.grey[200],
            width: 150,
            height: 150,
            child: Image.asset(
              imageurl,
              width: 110,
              height: 100,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(width: 10),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                fruitname,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 20),
              Text(
                inrFormat.format(price), // ✅ Works perfectly now
                style: const TextStyle(fontSize: 18),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('You bought $fruitname!'),
                      duration: const Duration(seconds: 2),
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepPurple,
                  foregroundColor: Colors.white,
                ),
                child: const Text('Buy Now'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
