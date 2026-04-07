import 'package:flutter/material.dart';

class MediaQueryExample extends StatelessWidget {
  const MediaQueryExample({super.key});

  @override
  Widget build(BuildContext context) {
    // Accessing properties via MediaQuery
    final size = MediaQuery.sizeOf(context);
    final orientation = MediaQuery.orientationOf(context);

    // Dynamic padding and font sizes
    final padding = size.width * 0.05;
    final titleFontSize = size.width > 600 ? 32.0 : 24.0;
    final infoFontSize = size.width > 600 ? 24.0 : 16.0;

    return Scaffold(
      appBar: AppBar(title: const Text('MediaQuery Example')),
      body: Center(
        child: Container(
          padding: EdgeInsets.all(padding),
          margin: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.blue.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Colors.blue, width: 2),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Screen Dimensions',
                style: TextStyle(fontSize: titleFontSize, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 20),
              Text('Width: ${size.width.toStringAsFixed(1)} logical pixels', style: TextStyle(fontSize: infoFontSize)),
              Text('Height: ${size.height.toStringAsFixed(1)} logical pixels', style: TextStyle(fontSize: infoFontSize)),
              const SizedBox(height: 20),
              Text(
                'Orientation: ${orientation.name}',
                style: TextStyle(fontSize: infoFontSize, color: Colors.blueGrey),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
