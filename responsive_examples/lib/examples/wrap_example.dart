import 'package:flutter/material.dart';

class WrapExample extends StatelessWidget {
  const WrapExample({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Wrap Example')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text('Row (Might overflow if too many items):', style: TextStyle(fontWeight: FontWeight.bold)),
            const SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  Chip(label: Text('Apple')),
                  SizedBox(width: 8),
                  Chip(label: Text('Banana')),
                  SizedBox(width: 8),
                  Chip(label: Text('Cherry')),
                  SizedBox(width: 8),
                  Chip(label: Text('Date')),
                  SizedBox(width: 8),
                  Chip(label: Text('Elderberry')),
                ],
              ),
            ),
            
            const SizedBox(height: 30),
            
            const Text('Wrap (Automatically moves to next line):', style: TextStyle(fontWeight: FontWeight.bold)),
            Container(
              padding: const EdgeInsets.all(8),
              color: Colors.grey.shade200,
              child: const Wrap(
                spacing: 12.0, // horizontal gap between items
                runSpacing: 8.0, // vertical gap between lines
                alignment: WrapAlignment.start, // aligns the items
                children: [
                  Chip(label: Text('Apple'), avatar: Icon(Icons.apple)),
                  Chip(label: Text('Banana')),
                  Chip(label: Text('Cherry')),
                  Chip(label: Text('Date')),
                  Chip(label: Text('Elderberry')),
                  Chip(label: Text('Fig')),
                  Chip(label: Text('Grape')),
                  Chip(label: Text('Honeydew')),
                  Chip(label: Text('Kiwi')),
                  Chip(label: Text('Lemon')),
                  Chip(label: Text('Mango')),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
