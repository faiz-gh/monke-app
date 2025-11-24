import 'package:flutter/material.dart';

class Bills extends StatefulWidget {
  const Bills({super.key});

  @override
  State<Bills> createState() => _BillsState();
}

class _BillsState extends State<Bills> {
  @override
  Widget build(BuildContext context) {
    // Sample data
    final bills = [
      {'id': 'bill_1', 'title': 'Grocery Bill'},
      {'id': 'bill_2', 'title': 'Utility Bill'},
      {'id': 'bill_3', 'title': 'Rent Bill'},
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Bills'),
      ),
      body: ListView.builder(
        itemCount: bills.length,
        itemBuilder: (context, index) {
          final bill = bills[index];
          return ListTile(
            leading: Icon(Icons.receipt),
            title: Text(
              bill['title']!,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 18.0,
              ),
            ),
            onTap: () {
              Navigator.pushNamed(context, '/bill_details', arguments: <String, String>{'id': bill['id']!});
            },
          );
        },
      ),
    );
  }
}
