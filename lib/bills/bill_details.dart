import 'package:flutter/material.dart';

class BillDetails extends StatefulWidget {
  const BillDetails({super.key});

  @override
  State<BillDetails> createState() => _BillDetailsState();
}

class _BillDetailsState extends State<BillDetails> {
  @override
  Widget build(BuildContext context) {
    Map<dynamic,dynamic> arguments = (ModalRoute.of(context)?.settings.arguments ??
        <String, String>{}) as Map;
    final id = arguments['id'];

    // Sample data
    final bills = {
      'bill_1': {
        'vendor_name': 'Supermarket',
        'total': 150.75,
        'items': [
          {'item': 'Apples', 'price': 2.50, 'quantity': 5},
          {'item': 'Milk', 'price': 3.00, 'quantity': 2},
          {'item': 'Bread', 'price': 2.25, 'quantity': 1},
        ]
      },
      'bill_2': {
        'vendor_name': 'Power Company',
        'total': 75.00,
        'items': [
          {'item': 'Electricity', 'price': 75.00, 'quantity': 1},
        ]
      },
      'bill_3': {
        'vendor_name': 'Landlord',
        'total': 1200.00,
        'items': [
          {'item': 'Rent', 'price': 1200.00, 'quantity': 1},
        ]
      }
    };

    final bill = bills[id];

    return Scaffold(
      appBar: AppBar(
        title: Text("Bill Details"),
      ),
      body: bill == null
          ? Center(
              child: Text("Bill not found!"),
            )
          : Container(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Vendor Name: ${bill['vendor_name'] ?? 'Not available'}", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                  SizedBox(height: 10),
                  Text("Total: \$${bill['total']}", style: TextStyle(fontSize: 18)),
                  SizedBox(height: 20),
                  Text("Items:", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  Expanded(
                    child: ListView.builder(
                      itemCount: (bill['items'] as List).length,
                      itemBuilder: (context, index) {
                        final item = (bill['items'] as List)[index];
                        return ListTile(
                          title: Text("${item['item']}"),
                          subtitle: Text("Price: \$${item['price']} | Quantity: ${item['quantity']}"),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
    );
  }
}
