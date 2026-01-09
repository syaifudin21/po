import 'package:flutter/material.dart';

class OfferListPage extends StatefulWidget {
  const OfferListPage({super.key});

  @override
  State<OfferListPage> createState() => _OfferListPageState();
}

class _OfferListPageState extends State<OfferListPage> {
  final List<Map<String, dynamic>> _offers = [
    {
      'id': 1,
      'title': 'Summer Sale',
      'discount': '25% off',
      'startDate': '2023-06-01',
      'endDate': '2023-08-31',
      'status': 'Active'
    },
    {
      'id': 2,
      'title': 'New Customer Discount',
      'discount': '15% off',
      'startDate': '2023-01-01',
      'endDate': '2023-12-31',
      'status': 'Active'
    },
    {
      'id': 3,
      'title': 'Holiday Special',
      'discount': '30% off',
      'startDate': '2022-12-15',
      'endDate': '2022-12-31',
      'status': 'Expired'
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Offer List'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.pushNamed(context, '/offer_create');
        },
        child: const Icon(Icons.add),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(8.0),
        itemCount: _offers.length,
        itemBuilder: (context, index) {
          final offer = _offers[index];
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4.0),
            child: ListTile(
              title: Text(offer['title']),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Discount: ${offer['discount']}'),
                  Text('Valid: ${offer['startDate']} to ${offer['endDate']}'),
                ],
              ),
              trailing: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                    decoration: BoxDecoration(
                      color: _getStatusColor(offer['status']),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Text(
                      offer['status'],
                      style: const TextStyle(color: Colors.white, fontSize: 12),
                    ),
                  ),
                ],
              ),
              onTap: () {
                Navigator.pushNamed(context, '/offer_detail');
              },
            ),
          );
        },
      ),
    );
  }

  Color _getStatusColor(String status) {
    switch (status) {
      case 'Active':
        return Colors.green;
      case 'Expired':
        return Colors.red;
      case 'Upcoming':
        return Colors.orange;
      default:
        return Colors.grey;
    }
  }
}