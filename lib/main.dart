import 'package:flutter/material.dart';
import 'model/product.dart';
import 'product_detail.dart';

void main() {
  runApp(const UniqloApp());
}

class UniqloApp extends StatelessWidget {
  const UniqloApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Uniqlo',
      home: ProductListPage(),
    );
  }
}

final List<Product> products = [
  Product(
    name: 'U Crew Neck T-Shirt',
    price: 390,
    image: 'assets/images/tshirt.webp',
    description: 'Simple cotton t-shirt',
  ),
  Product(
    name: 'Ultra Light Down Jacket',
    price: 2990,
    image: 'assets/images/jacket.webp',
    description: 'Lightweight and warm',
  ),
];
class ProductListPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('UNIQLO')),
      body: ListView.builder(
        itemCount: products.length,
        itemBuilder: (context, index) {
          final product = products[index];

          return ListTile(
            leading: Image.asset(
              product.image,
              width: 60,
              fit: BoxFit.cover,
            ),
            title: Text(product.name),
            subtitle: Text('${product.price} THB'),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => ProductDetailPage(product: product),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
