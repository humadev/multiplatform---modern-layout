import 'package:flutter/material.dart';

class LayoutBuilderExample extends StatelessWidget {
  const LayoutBuilderExample({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('LayoutBuilder Example')),
      body: LayoutBuilder(
        builder: (context, constraints) {
          // Determine layout based on availability space, not screen size
          if (constraints.maxWidth > 600) {
            return _buildWideLayout();
          } else {
            return _buildNarrowLayout();
          }
        },
      ),
    );
  }

  Widget _buildWideLayout() {
    return Row(
      children: [
        Expanded(
          flex: 1,
          child: Container(
            color: Colors.blueGrey.shade100,
            child: const Center(child: Text('Sidebar', style: TextStyle(fontSize: 24))),
          ),
        ),
        Expanded(
          flex: 3,
          child: Container(
            color: Colors.white,
            child: const Center(child: Text('Main Content', style: TextStyle(fontSize: 24))),
          ),
        ),
      ],
    );
  }

  Widget _buildNarrowLayout() {
    return Column(
      children: [
        Expanded(
          flex: 1,
          child: Container(
            color: Colors.blueGrey.shade100,
            child: const Center(child: Text('Top Navigation / Header', style: TextStyle(fontSize: 24))),
          ),
        ),
        Expanded(
          flex: 4,
          child: Container(
            color: Colors.white,
            child: const Center(child: Text('Main Content', style: TextStyle(fontSize: 24))),
          ),
        ),
      ],
    );
  }
}
