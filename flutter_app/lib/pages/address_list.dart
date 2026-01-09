import 'package:flutter/material.dart';

class AddressListPage extends StatefulWidget {
  const AddressListPage({super.key});

  @override
  State<AddressListPage> createState() => _AddressListPageState();
}

class _AddressListPageState extends State<AddressListPage> {
  final List<Map<String, String>> _addresses = [
    {
      'name': 'Home Address',
      'street': '123 Main Street',
      'city': 'New York',
      'state': 'NY',
      'zip': '10001'
    },
    {
      'name': 'Office Address',
      'street': '456 Business Ave',
      'city': 'New York',
      'state': 'NY',
      'zip': '10002'
    },
    {
      'name': 'Vacation Home',
      'street': '789 Beach Blvd',
      'city': 'Miami',
      'state': 'FL',
      'zip': '33101'
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Address List'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // Add new address functionality
        },
        child: const Icon(Icons.add),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(8.0),
        itemCount: _addresses.length,
        itemBuilder: (context, index) {
          final address = _addresses[index];
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4.0),
            child: ListTile(
              title: Text(address['name']!),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('${address['street']}, ${address['city']}, ${address['state']} ${address['zip']}'),
                ],
              ),
              trailing: const Icon(Icons.chevron_right),
              onTap: () {
                Navigator.pushNamed(context, '/address_detail');
              },
            ),
          );
        },
      ),
    );
  }
}