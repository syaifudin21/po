import 'package:flutter/material.dart';

class CustomerListPage extends StatefulWidget {
  const CustomerListPage({super.key});

  @override
  State<CustomerListPage> createState() => _CustomerListPageState();
}

class _CustomerListPageState extends State<CustomerListPage> {
  final List<Map<String, String>> _customers = [
    {'name': 'John Doe', 'email': 'john@example.com', 'phone': '+1-234-567-8900'},
    {'name': 'Jane Smith', 'email': 'jane@example.com', 'phone': '+1-234-567-8901'},
    {'name': 'Robert Johnson', 'email': 'robert@example.com', 'phone': '+1-234-567-8902'},
    {'name': 'Emily Davis', 'email': 'emily@example.com', 'phone': '+1-234-567-8903'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Customer List'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.pushNamed(context, '/customer_create');
        },
        child: const Icon(Icons.add),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(8.0),
        itemCount: _customers.length,
        itemBuilder: (context, index) {
          final customer = _customers[index];
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4.0),
            child: ListTile(
              leading: CircleAvatar(
                child: Text(customer['name']!.split(' ').first[0]),
              ),
              title: Text(customer['name']!),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(customer['email']!),
                  Text(customer['phone']!),
                ],
              ),
              trailing: const Icon(Icons.chevron_right),
              onTap: () {
                // Navigate to customer detail page (not implemented yet)
              },
            ),
          );
        },
      ),
    );
  }
}