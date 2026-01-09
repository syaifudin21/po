import 'package:flutter/material.dart';

class ProductListPage extends StatefulWidget {
  const ProductListPage({super.key});

  @override
  State<ProductListPage> createState() => _ProductListPageState();
}

class _ProductListPageState extends State<ProductListPage> {
  final List<Map<String, dynamic>> _products = [
    {
      'id': 1,
      'name': 'Wireless Headphones',
      'category': 'Electronics',
      'price': 99.99,
      'stock': 25,
      'available': true
    },
    {
      'id': 2,
      'name': 'Desk Lamp',
      'category': 'Home Decor',
      'price': 29.99,
      'stock': 50,
      'available': true
    },
    {
      'id': 3,
      'name': 'Coffee Mug',
      'category': 'Kitchen',
      'price': 12.99,
      'stock': 0,
      'available': false
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Product List'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.pushNamed(context, '/product_create');
        },
        child: const Icon(Icons.add),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(8.0),
        itemCount: _products.length,
        itemBuilder: (context, index) {
          final product = _products[index];
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4.0),
            child: ListTile(
              title: Text(product['name']),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Category: ${product['category']}'),
                  Text('Price: \$${product['price'].toStringAsFixed(2)}'),
                ],
              ),
              trailing: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text('Stock: ${product['stock']}'),
                  const SizedBox(height: 4),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                    decoration: BoxDecoration(
                      color: product['available'] ? Colors.green : Colors.red,
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Text(
                      product['available'] ? 'In Stock' : 'Out of Stock',
                      style: const TextStyle(color: Colors.white, fontSize: 12),
                    ),
                  ),
                ],
              ),
              onTap: () {
                // Navigate to product detail page (not implemented yet)
              },
            ),
          );
        },
      ),
    );
  }
}