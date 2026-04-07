import 'package:flutter/material.dart';
import 'examples/media_query_example.dart';
import 'examples/layout_builder_example.dart';
import 'examples/aspect_ratio_example.dart';
import 'examples/fractionally_sized_box_example.dart';
import 'examples/orientation_builder_example.dart';
import 'examples/flex_row_column_example.dart';
import 'examples/expanded_flexible_example.dart';
import 'examples/grid_view_example.dart';
import 'examples/wrap_example.dart';
import 'examples/adaptive_dashboard_example.dart';

void main() {
  runApp(const ResponsiveExamplesApp());
}

class ResponsiveExamplesApp extends StatelessWidget {
  const ResponsiveExamplesApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Responsive Layout Examples',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        useMaterial3: true,
      ),
      home: const MainMenuScreen(),
    );
  }
}

class MainMenuScreen extends StatelessWidget {
  const MainMenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Responsive Examples'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: ListView(
        children: [
          _buildMenuItem(context, 'MediaQuery Example', const MediaQueryExample(), Icons.devices),
          _buildMenuItem(context, 'LayoutBuilder Example', const LayoutBuilderExample(), Icons.view_sidebar),
          _buildMenuItem(context, 'AspectRatio Example', const AspectRatioExample(), Icons.aspect_ratio),
          _buildMenuItem(context, 'FractionallySizedBox Example', const FractionallySizedBoxExample(), Icons.branding_watermark),
          _buildMenuItem(context, 'OrientationBuilder Example', const OrientationBuilderExample(), Icons.screen_rotation),
          const Divider(),
          _buildMenuItem(context, 'Flex, Row & Column Example', const FlexRowColumnExample(), Icons.view_comfy_alt),
          _buildMenuItem(context, 'Expanded & Flexible Example', const ExpandedFlexibleExample(), Icons.expand),
          _buildMenuItem(context, 'GridView Example', const GridViewExample(), Icons.grid_view),
          _buildMenuItem(context, 'Wrap Example', const WrapExample(), Icons.wrap_text),
          const Divider(),
          _buildMenuItem(context, 'Adaptive Dashboard Case Study', const AdaptiveDashboardExample(), Icons.dashboard_customize),
        ],
      ),
    );
  }

  Widget _buildMenuItem(BuildContext context, String title, Widget destination, IconData icon) {
    return ListTile(
      leading: Icon(icon, color: Theme.of(context).colorScheme.primary),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w500)),
      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => destination),
        );
      },
    );
  }
}
