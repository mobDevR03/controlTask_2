// ignore_for_file: file_names

import 'Product.dart';
import 'package:flutter/material.dart';
import 'DetailedPage.dart';

class Catalog extends StatelessWidget {
  Catalog({super.key});

  final List<IconData> icons = [
    Icons.phone,
    Icons.badge,
    Icons.laptop,
    Icons.watch,
    Icons.wallet,
    Icons.headphones,
    Icons.tv,
    Icons.microwave,
    Icons.mouse,
    Icons.chair,
  ];

  late final List<Product> products = List.generate(
    10,
    (i) => Product(
      icon: icons[i % icons.length],
      title: 'Item ${i + 1}',
      description: 'Description of the item ${i + 1}',
    ),
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      
      appBar: AppBar(
        title: Text('TechStore'), 
        leading: const Hero(
          tag: 'back_button', 
          child: SizedBox(width: 24, height: 24),
        ),
      ),

      body: ListView.builder(
        itemCount: products.length,
        itemBuilder: (context, index) {
          final product = products[index];

          return Card(
            child: ListTile(
              leading: ClipRRect(
                child: Hero(
                  tag: 'product_$index',
                  child: Icon(product.icon, size: 30),
                ),
              ),

              title: Text(product.title),

              subtitle: Text(product.description),

              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) =>
                        DetailedPage(product: product, heroTag: 'product_$index'),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
