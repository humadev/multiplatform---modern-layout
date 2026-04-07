import 'package:flutter/material.dart';

class FractionallySizedBoxExample extends StatelessWidget {
  const FractionallySizedBoxExample({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('FractionallySizedBox Example')),
      body: Stack(
        children: [
          // Background representation
          Container(color: Colors.grey.shade200),

          // First fraction: Centers a box that takes 80% width and 20% height
          Center(
            child: FractionallySizedBox(
              widthFactor: 0.8, // 80% of screen width
              heightFactor: 0.2, // 20% of screen height
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.teal,
                  borderRadius: BorderRadius.circular(16),
                ),
                alignment: Alignment.center,
                child: const Text(
                  '80% Width\n20% Height',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ),

          // Top left corner taking fractional size
          Align(
            alignment: Alignment.topLeft,
            child: FractionallySizedBox(
              widthFactor: 0.3,
              heightFactor: 0.3,
              child: Container(
                color: Colors.redAccent.withValues(alpha: 0.7),
                child: const Center(child: Text('30% x 30%', style: TextStyle(color: Colors.white))),
              ),
            ),
          )
        ],
      ),
    );
  }
}
