import 'package:flutter/material.dart';
import '../services/vehicle_state.dart';
import '../theme/app_theme.dart';
import '../widgets/connection_badge.dart';
import '../widgets/metric_card.dart';
import '../widgets/section_title.dart';
import '../models/driving_mode.dart';

class DashboardScreen extends StatelessWidget {
  final VehicleState state;
  const DashboardScreen({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 24),
      children: [
        Row(children: [
          const Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('ROADBOT', style: TextStyle(color: AppTheme.accent, fontSize: 12, letterSpacing: 2, fontWeight: FontWeight.w800)),
            SizedBox(height: 5),
            Text('Dashboard', style: TextStyle(fontSize: 28, fontWeight: FontWeight.w800)),
          ])),
          ConnectionBadge(connected: state.isConnected),
        ]),
        const SizedBox(height: 22),
        Card(child: Padding(
          padding: const EdgeInsets.all(18),
          child: Row(children: [
            Container(
              width: 54, height: 54,
              decoration: BoxDecoration(color: AppTheme.accent.withValues(alpha: 0.12), borderRadius: BorderRadius.circular(16)),
              child: const Icon(Icons.directions_car_filled, color: AppTheme.accent, size: 29),
            ),
            const SizedBox(width: 14),
            Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              const Text('Vehicle status', style: TextStyle(color: AppTheme.muted, fontSize: 12)),
              const SizedBox(height: 5),
              Text(state.isPoweredOn ? 'Powered on' : 'Powered off',
                  style: const TextStyle(fontSize: 19, fontWeight: FontWeight.w700)),
            ])),
            Switch(value: state.isPoweredOn, onChanged: state.isConnected ? (_) => state.togglePower() : null),
          ]),
        )),
        const SizedBox(height: 24),
        const SectionTitle(title: 'Quick overview', subtitle: 'Data received from the monitoring system'),
        const SizedBox(height: 10),
        GridView.count(
          crossAxisCount: 2,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          childAspectRatio: 1.45,
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
          children: [
            MetricCard(title: 'Battery', value: '${state.data.batteryPercent}', unit: '%', icon: Icons.battery_charging_full),
            MetricCard(title: 'Speed', value: '${state.data.speedPercent.toStringAsFixed(0)}', unit: '%', icon: Icons.speed, color: AppTheme.blue),
            MetricCard(title: 'Distance', value: state.data.distanceCm.toStringAsFixed(0), unit: 'cm', icon: Icons.radar, color: AppTheme.warning),
            MetricCard(title: 'Active mode', value: _shortMode(state.activeMode), unit: '', icon: Icons.alt_route, color: AppTheme.blue),
          ],
        ),
        const SizedBox(height: 20),
        Card(child: Padding(
          padding: const EdgeInsets.all(17),
          child: Row(children: [
            const Icon(Icons.info_outline, color: AppTheme.blue),
            const SizedBox(width: 12),
            Expanded(child: Text(
              state.isConnected ? 'The car is connected. Open Controller to drive it.' : 'Connect the car in Settings to get started.',
              style: const TextStyle(fontSize: 13, color: AppTheme.muted),
            )),
          ]),
        )),
      ],
    );
  }

  String _shortMode(DrivingMode mode) {
    switch (mode) {
      case DrivingMode.manual: return 'Manual';
      case DrivingMode.obstacleAvoidance: return 'Obstacle';
      case DrivingMode.lineFollowing: return 'Line';
      case DrivingMode.autonomous: return 'Auto';
    }
  }
}
