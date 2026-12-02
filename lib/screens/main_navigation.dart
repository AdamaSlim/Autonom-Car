import 'package:flutter/material.dart';
import '../services/vehicle_state.dart';
import '../theme/app_theme.dart';
import 'dashboard_screen.dart';
import 'controller_screen.dart';
import 'driving_modes_screen.dart';
import 'monitoring_screen.dart';
import 'settings_screen.dart';

class MainNavigation extends StatefulWidget {
  final VehicleState vehicleState;
  const MainNavigation({super.key, required this.vehicleState});
  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final screens = [
      DashboardScreen(state: widget.vehicleState),
      ControllerScreen(state: widget.vehicleState),
      DrivingModesScreen(state: widget.vehicleState),
      MonitoringScreen(state: widget.vehicleState),
      SettingsScreen(state: widget.vehicleState),
    ];
    return OrientationBuilder(builder: (context, orientation) {
      if (orientation == Orientation.landscape) {
        return Scaffold(body: SafeArea(child: Row(children: [
          NavigationRail(
            selectedIndex: selectedIndex,
            onDestinationSelected: (index) => setState(() => selectedIndex = index),
            labelType: NavigationRailLabelType.none,
            destinations: const [
              NavigationRailDestination(icon: Icon(Icons.dashboard_outlined), selectedIcon: Icon(Icons.dashboard), label: Text('Home')),
              NavigationRailDestination(icon: Icon(Icons.gamepad_outlined), selectedIcon: Icon(Icons.gamepad), label: Text('Control')),
              NavigationRailDestination(icon: Icon(Icons.alt_route), label: Text('Modes')),
              NavigationRailDestination(icon: Icon(Icons.monitor_heart_outlined), selectedIcon: Icon(Icons.monitor_heart), label: Text('Monitor')),
              NavigationRailDestination(icon: Icon(Icons.settings_outlined), selectedIcon: Icon(Icons.settings), label: Text('Settings')),
            ],
          ),
          const VerticalDivider(width: 1, thickness: 1, color: AppTheme.border),
          Expanded(child: screens[selectedIndex]),
        ])));
      }
      return Scaffold(
        body: SafeArea(child: screens[selectedIndex]),
        bottomNavigationBar: NavigationBar(
          selectedIndex: selectedIndex,
          onDestinationSelected: (index) => setState(() => selectedIndex = index),
          destinations: const [
            NavigationDestination(icon: Icon(Icons.dashboard_outlined), selectedIcon: Icon(Icons.dashboard), label: 'Home'),
            NavigationDestination(icon: Icon(Icons.gamepad_outlined), selectedIcon: Icon(Icons.gamepad), label: 'Control'),
            NavigationDestination(icon: Icon(Icons.alt_route), label: 'Modes'),
            NavigationDestination(icon: Icon(Icons.monitor_heart_outlined), selectedIcon: Icon(Icons.monitor_heart), label: 'Monitor'),
            NavigationDestination(icon: Icon(Icons.settings_outlined), selectedIcon: Icon(Icons.settings), label: 'Settings'),
          ],
        ),
      );
    });
  }
}
