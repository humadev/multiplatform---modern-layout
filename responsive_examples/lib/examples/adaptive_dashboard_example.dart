import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class AdaptiveDashboardExample extends StatefulWidget {
  const AdaptiveDashboardExample({super.key});

  @override
  State<AdaptiveDashboardExample> createState() => _AdaptiveDashboardExampleState();
}

class _AdaptiveDashboardExampleState extends State<AdaptiveDashboardExample> {
  int _selectedIndex = 0;
  bool _switchValue = true;
  double _sliderValue = 50.0;

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  // --- Adaptive Wrappers ---

  Widget _buildAdaptiveScaffold(BuildContext context, Widget body) {
    final isIOS = Theme.of(context).platform == TargetPlatform.iOS || Theme.of(context).platform == TargetPlatform.macOS;
    final size = MediaQuery.sizeOf(context);
    final isMobile = size.width <= 600;

    if (isIOS) {
      if (isMobile) {
         return CupertinoTabScaffold(
          tabBar: CupertinoTabBar(
            items: const [
              BottomNavigationBarItem(icon: Icon(CupertinoIcons.home), label: 'Home'),
              BottomNavigationBarItem(icon: Icon(CupertinoIcons.settings), label: 'Settings'),
            ],
            currentIndex: _selectedIndex,
            onTap: _onItemTapped,
          ),
          tabBuilder: (context, index) {
            return CupertinoPageScaffold(
              navigationBar: const CupertinoNavigationBar(middle: Text('Adaptive Dashboard')),
              child: SafeArea(child: Material(child: body)),
            );
          },
        );
      } else {
        return CupertinoPageScaffold(
          navigationBar: const CupertinoNavigationBar(middle: Text('Adaptive Dashboard')),
          child: SafeArea(child: Material(child: _buildResponsiveBody(context, body))),
        );
      }
    } else {
      return Scaffold(
        appBar: AppBar(title: const Text('Adaptive Dashboard')),
        body: _buildResponsiveBody(context, body),
        bottomNavigationBar: isMobile
            ? BottomNavigationBar(
                items: const [
                  BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
                  BottomNavigationBarItem(icon: Icon(Icons.settings), label: 'Settings'),
                ],
                currentIndex: _selectedIndex,
                onTap: _onItemTapped,
              )
            : null,
      );
    }
  }

  // --- Responsive Layout Logic ---

  Widget _buildResponsiveBody(BuildContext context, Widget content) {
    final size = MediaQuery.sizeOf(context);

    if (size.width > 900) {
      // Desktop: Sidebar + Content
      return Row(
        children: [
          _buildSidebar(),
          Expanded(child: content),
        ],
      );
    } else if (size.width > 600) {
      // Tablet: Navigation Rail + Content
      return Row(
        children: [
          _buildNavigationRail(),
          Expanded(child: content),
        ],
      );
    } else {
      // Mobile: Just Content (Bottom nav is handled in Scaffold)
      return content;
    }
  }

  Widget _buildSidebar() {
    return Container(
      width: 250,
      color: Colors.grey.withValues(alpha: 0.1),
      child: Column(
        children: [
          const UserAccountsDrawerHeader(
            accountName: Text('John Doe'),
            accountEmail: Text('john@example.com'),
            currentAccountPicture: CircleAvatar(child: Icon(Icons.person)),
          ),
          ListTile(
            leading: const Icon(Icons.home),
            title: const Text('Home'),
            selected: _selectedIndex == 0,
            onTap: () => _onItemTapped(0),
          ),
          ListTile(
            leading: const Icon(Icons.settings),
            title: const Text('Settings'),
            selected: _selectedIndex == 1,
            onTap: () => _onItemTapped(1),
          ),
        ],
      ),
    );
  }

  Widget _buildNavigationRail() {
    return NavigationRail(
      selectedIndex: _selectedIndex,
      onDestinationSelected: _onItemTapped,
      labelType: NavigationRailLabelType.selected,
      destinations: const [
        NavigationRailDestination(
          icon: Icon(Icons.home_outlined),
          selectedIcon: Icon(Icons.home),
          label: Text('Home'),
        ),
        NavigationRailDestination(
          icon: Icon(Icons.settings_outlined),
          selectedIcon: Icon(Icons.settings),
          label: Text('Settings'),
        ),
      ],
    );
  }

  // --- Content ---

  @override
  Widget build(BuildContext context) {
    // Determine crossAxisCount based on screen width
    final screenWidth = MediaQuery.sizeOf(context).width;
    int crossAxisCount = 1; // Default for mobile
    if (screenWidth > 1200) {
      crossAxisCount = 4;
    } else if (screenWidth > 900) {
      crossAxisCount = 3;
    } else if (screenWidth > 600) {
      crossAxisCount = 2;
    }

    Widget content = SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Text('Platform Adaptive Controls', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          const SizedBox(height: 16),
          Card(
            elevation: 4,
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Adaptive Switch'),
                      Switch.adaptive(
                        value: _switchValue,
                        onChanged: (val) => setState(() => _switchValue = val),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  const Text('Adaptive Slider'),
                  Slider.adaptive(
                    value: _sliderValue,
                    min: 0,
                    max: 100,
                    onChanged: (val) => setState(() => _sliderValue = val),
                  ),
                  const SizedBox(height: 16),
                  const Text('Adaptive Progress Indicator'),
                  const SizedBox(height: 16),
                  const CircularProgressIndicator.adaptive(),
                ],
              ),
            ),
          ),
          const SizedBox(height: 32),
          const Text('Responsive Grid Data', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          const SizedBox(height: 16),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: crossAxisCount,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              childAspectRatio: 1.5,
            ),
            itemCount: 8,
            itemBuilder: (context, index) {
              return Card(
                color: Colors.blueAccent.withValues(alpha: 0.2),
                elevation: 2,
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.bar_chart, size: 40, color: Colors.blue.shade700),
                      const SizedBox(height: 8),
                      Text('Metric $index', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );

    return _buildAdaptiveScaffold(context, content);
  }
}
