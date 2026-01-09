import 'package:flutter/material.dart';

class InvoiceListPage extends StatefulWidget {
  const InvoiceListPage({super.key});

  @override
  State<InvoiceListPage> createState() => _InvoiceListPageState();
}

class _InvoiceListPageState extends State<InvoiceListPage> {
  final List<Map<String, dynamic>> _invoices = [
    {
      'id': 'INV-001',
      'customer': 'John Doe',
      'date': '2023-01-15',
      'dueDate': '2023-02-15',
      'amount': 275.00,
      'status': 'Paid'
    },
    {
      'id': 'INV-002',
      'customer': 'Jane Smith',
      'date': '2023-01-20',
      'dueDate': '2023-02-20',
      'amount': 450.00,
      'status': 'Pending'
    },
    {
      'id': 'INV-003',
      'customer': 'Robert Johnson',
      'date': '2023-01-25',
      'dueDate': '2023-02-25',
      'amount': 125.50,
      'status': 'Overdue'
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Invoice List'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.pushNamed(context, '/invoice_create');
        },
        child: const Icon(Icons.add),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(8.0),
        itemCount: _invoices.length,
        itemBuilder: (context, index) {
          final invoice = _invoices[index];
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4.0),
            child: ListTile(
              title: Text(invoice['id']),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Customer: ${invoice['customer']}'),
                  Text('Date: ${invoice['date']}'),
                ],
              ),
              trailing: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text('\$${invoice['amount'].toStringAsFixed(2)}'),
                  const SizedBox(height: 4),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                    decoration: BoxDecoration(
                      color: _getStatusColor(invoice['status']),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Text(
                      invoice['status'],
                      style: const TextStyle(color: Colors.white, fontSize: 12),
                    ),
                  ),
                ],
              ),
              onTap: () {
                Navigator.pushNamed(context, '/invoice_detail');
              },
            ),
          );
        },
      ),
    );
  }

  Color _getStatusColor(String status) {
    switch (status) {
      case 'Paid':
        return Colors.green;
      case 'Pending':
        return Colors.orange;
      case 'Overdue':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }
}