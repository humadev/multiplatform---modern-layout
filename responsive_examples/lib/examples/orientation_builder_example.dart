import 'package:flutter/material.dart';

class OrientationBuilderExample extends StatelessWidget {
  const OrientationBuilderExample({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('OrientationBuilder Example')),
      body: OrientationBuilder(
        builder: (context, orientation) {
          // Adjust layout based on physical orientation of device
          final isPortrait = orientation == Orientation.portrait;

          return Column(
            children: [
              Container(
                width: double.infinity,
                color: isPortrait ? Colors.indigo.shade100 : Colors.teal.shade100,
                padding: const EdgeInsets.all(16),
                child: Text(
                  'Current Orientation: ${isPortrait ? 'Portrait' : 'Landscape'}',
                  style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  textAlign: TextAlign.center,
                ),
              ),
              Expanded(
                child: GridView.builder(
                  padding: const EdgeInsets.all(8),
                  // More columns if we are in landscape!
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: isPortrait ? 2 : 4,
                    crossAxisSpacing: 8,
                    mainAxisSpacing: 8,
                  ),
                  itemCount: 20,
                  itemBuilder: (context, index) {
                    return Card(
                      color: isPortrait ? Colors.indigo.shade300 : Colors.teal.shade300,
                      child: Center(
                        child: Text(
                          'Item $index',
                          style: const TextStyle(color: Colors.white, fontSize: 18),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
