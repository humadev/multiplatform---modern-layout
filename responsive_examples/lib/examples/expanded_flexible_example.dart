import 'package:flutter/material.dart';

class ExpandedFlexibleExample extends StatelessWidget {
  const ExpandedFlexibleExample({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Expanded & Flexible Example')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text('Using Expanded (Forces child to take available space):', style: TextStyle(fontWeight: FontWeight.bold)),
            Container(
              color: Colors.grey.shade200,
              child: Row(
                children: [
                  Container(width: 100, height: 50, color: Colors.purple),
                  Expanded(
                    child: Container(height: 50, color: Colors.deepOrange, child: const Center(child: Text('Takes all remaining space'))),
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 24),
            
            const Text('Using Flexible (Allows child to take space, but can be smaller):', style: TextStyle(fontWeight: FontWeight.bold)),
            Container(
              color: Colors.grey.shade200,
              child: Row(
                children: [
                  Container(width: 100, height: 50, color: Colors.purple),
                  Flexible(
                    // loose fit allows it to be its natural size but not exceed available space
                    fit: FlexFit.loose,
                    child: Container(width: 150, height: 50, color: Colors.deepOrange, child: const Center(child: Text('Width 150'))),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            const Text('Expanded with Flex properties:', style: TextStyle(fontWeight: FontWeight.bold)),
            Container(
              color: Colors.grey.shade200,
              child: Row(
                children: [
                  Expanded(
                    flex: 2, // Takes 2/3 of space
                    child: Container(height: 50, color: Colors.purple, child: const Center(child: Text('Flex 2'))),
                  ),
                  Expanded(
                    flex: 1, // Takes 1/3 of space
                    child: Container(height: 50, color: Colors.deepOrange, child: const Center(child: Text('Flex 1'))),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
