import 'package:flutter/material.dart';

void main() {
  runApp(const UniqloApp());
}

class UniqloApp extends StatelessWidget {
  const UniqloApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Uniqlo',
      home: const UniqloHomePage(),
    );
  }
}

class UniqloHomePage extends StatelessWidget {
  const UniqloHomePage({super.key});

  final List<Map<String, String>> products = const [
    {
      'name': 'Uniqlo T-Shirt',
      'price': '฿390',
      'image': 'https://placehold.co/100x100'
    },
    {
      'name': 'Uniqlo Jacket',
      'price': '฿1,490',
      'image': 'https://placehold.co/100x100'
    },
    {
      'name': 'Uniqlo Jeans',
      'price': '฿1,290',
      'image': 'https://placehold.co/100x100'
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Uniqlo'),
        backgroundColor: Colors.red,
      ),
      body: ListView.builder(
        itemCount: products.length,
        itemBuilder: (context, index) {
          return Card(
            margin: const EdgeInsets.all(8),
            child: ListTile(
              leading: Image.network(products[index]['image']!),
              title: Text(products[index]['name']!),
              subtitle: Text(products[index]['price']!),
            ),
          );
        },
      ),
    );
  }
}
