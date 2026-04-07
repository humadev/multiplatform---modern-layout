import 'package:flutter/material.dart';

class FlexRowColumnExample extends StatelessWidget {
  const FlexRowColumnExample({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Flex, Row & Column')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _buildSectionHeader('Column (Vertical Layout)'),
            Container(
              height: 150,
              color: Colors.grey.shade200,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: _getColoredBoxes(),
              ),
            ),
            
            const SizedBox(height: 24),
            
            _buildSectionHeader('Row (Horizontal Layout)'),
            Container(
              color: Colors.grey.shade200,
              padding: const EdgeInsets.symmetric(vertical: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: _getColoredBoxes(),
              ),
            ),
            
            const SizedBox(height: 24),
            
            _buildSectionHeader('Flex (Axis.vertical)'),
            Container(
              height: 150,
              color: Colors.grey.shade200,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Flex(
                direction: Axis.vertical,
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: _getColoredBoxes(),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Text(
        title,
        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
      ),
    );
  }

  List<Widget> _getColoredBoxes() {
    return [
      Container(width: 50, height: 50, color: Colors.amber),
      Container(width: 50, height: 50, color: Colors.blue),
      Container(width: 50, height: 50, color: Colors.red),
    ];
  }
}
