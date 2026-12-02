import 'package:flutter/material.dart';
import '../services/vehicle_state.dart';
import '../theme/app_theme.dart';
import '../widgets/metric_card.dart';
import '../widgets/section_title.dart';

class MonitoringScreen extends StatelessWidget {
  final VehicleState state;
  const MonitoringScreen({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    final data = state.data;
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 24),
      children: [
        const Text('Monitoring', style: TextStyle(fontSize: 28, fontWeight: FontWeight.w800)),
        const SizedBox(height: 5),
        const Text('Car sensor status and alerts.', style: TextStyle(color: AppTheme.muted)),
        const SizedBox(height: 23),
        const SectionTitle(title: 'Measurements'),
        const SizedBox(height: 10),
        GridView.count(
          crossAxisCount: 2,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          childAspectRatio: 1.45,
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
          children: [
            MetricCard(title: 'Ultrasonic distance', value: data.distanceCm.toStringAsFixed(0), unit: 'cm', icon: Icons.radar, color: AppTheme.blue),
            MetricCard(title: 'Battery', value: data.batteryVoltage.toStringAsFixed(1), unit: 'V', icon: Icons.battery_full),
            MetricCard(title: 'Speed', value: data.speedPercent.toStringAsFixed(0), unit: '%', icon: Icons.speed, color: AppTheme.warning),
            MetricCard(title: 'Battery level', value: '${data.batteryPercent}', unit: '%', icon: Icons.battery_charging_full),
          ],
        ),
        const SizedBox(height: 22),
        const SectionTitle(title: 'Line sensors'),
        const SizedBox(height: 10),
        Card(child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _SensorIndicator(label: 'Left', active: data.leftLineDetected),
              _SensorIndicator(label: 'Center', active: data.centerLineDetected),
              _SensorIndicator(label: 'Right', active: data.rightLineDetected),
            ],
          ),
        )),
        const SizedBox(height: 22),
        const SectionTitle(title: 'Alerts'),
        const SizedBox(height: 10),
        _AlertTile(
          icon: data.obstacleDetected ? Icons.warning_amber_rounded : Icons.check_circle_outline,
          color: data.obstacleDetected ? AppTheme.danger : AppTheme.accent,
          title: data.obstacleDetected ? 'Obstacle detected' : 'No obstacle detected',
          subtitle: 'Ultrasonic sensor – demo value',
        ),
        const SizedBox(height: 8),
        _AlertTile(
          icon: data.batteryPercent < 20 ? Icons.battery_alert : Icons.battery_saver,
          color: data.batteryPercent < 20 ? AppTheme.danger : AppTheme.accent,
          title: data.batteryPercent < 20 ? 'Low battery' : 'Battery level OK',
          subtitle: 'Current level: ${data.batteryPercent}%',
        ),
        const SizedBox(height: 15),
        const Text('The values shown are simulated for now. They will be replaced with data from the Arduino.',
            style: TextStyle(color: AppTheme.muted, fontSize: 12)),
      ],
    );
  }
}

class _SensorIndicator extends StatelessWidget {
  final String label;
  final bool active;
  const _SensorIndicator({required this.label, required this.active});

  @override
  Widget build(BuildContext context) {
    final color = active ? AppTheme.accent : AppTheme.muted;
    return Column(children: [
      Icon(Icons.sensors, color: color, size: 27),
      const SizedBox(height: 7),
      Text(label, style: const TextStyle(fontSize: 12)),
      const SizedBox(height: 4),
      Text(active ? 'Detected' : 'Clear', style: TextStyle(color: color, fontSize: 11)),
    ]);
  }
}

class _AlertTile extends StatelessWidget {
  final IconData icon;
  final Color color;
  final String title;
  final String subtitle;
  const _AlertTile({required this.icon, required this.color, required this.title, required this.subtitle});

  @override
  Widget build(BuildContext context) {
    return Card(child: ListTile(
      leading: Icon(icon, color: color),
      title: Text(title, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
      subtitle: Text(subtitle, style: const TextStyle(fontSize: 11, color: AppTheme.muted)),
    ));
  }
}
