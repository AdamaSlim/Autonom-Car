import 'package:flutter/material.dart';
import '../models/driving_mode.dart';
import '../services/vehicle_state.dart';
import '../theme/app_theme.dart';
import '../widgets/section_title.dart';

class DrivingModesScreen extends StatelessWidget {
  final VehicleState state;
  const DrivingModesScreen({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 24),
      children: [
        const Text('Driving Modes', style: TextStyle(fontSize: 28, fontWeight: FontWeight.w800)),
        const SizedBox(height: 5),
        const Text('Choose how the car should move.', style: TextStyle(color: AppTheme.muted)),
        const SizedBox(height: 24),
        const SectionTitle(title: 'Available modes'),
        const SizedBox(height: 12),
        _ModeCard(
          title: 'Manual driving',
          description: 'Drive the car using your phone joystick.',
          icon: Icons.gamepad,
          selected: state.activeMode == DrivingMode.manual,
          onTap: () => state.setMode(DrivingMode.manual),
        ),
        _ModeCard(
          title: 'Obstacle avoidance',
          description: 'The ultrasonic sensor detects obstacles and helps the car avoid them.',
          icon: Icons.radar,
          selected: state.activeMode == DrivingMode.obstacleAvoidance,
          onTap: () => state.setMode(DrivingMode.obstacleAvoidance),
        ),
        _ModeCard(
          title: 'Line Following',
          description: 'The sensors follow a line on the ground.',
          icon: Icons.route,
          selected: state.activeMode == DrivingMode.lineFollowing,
          onTap: () => state.setMode(DrivingMode.lineFollowing),
        ),
        const SizedBox(height: 8),
        _ModeCard(
          title: 'Advanced autonomous driving',
          description: 'Planned for a future version.',
          icon: Icons.explore,
          selected: false,
          enabled: false,
          onTap: () {},
        ),
        const SizedBox(height: 14),
        if (!state.isConnected)
          const Text('Mode selection is currently shown in demo mode while offline.',
              style: TextStyle(color: AppTheme.warning, fontSize: 12)),
      ],
    );
  }
}

class _ModeCard extends StatelessWidget {
  final String title;
  final String description;
  final IconData icon;
  final bool selected;
  final bool enabled;
  final VoidCallback onTap;

  const _ModeCard({
    required this.title,
    required this.description,
    required this.icon,
    required this.selected,
    required this.onTap,
    this.enabled = true,
  });

  @override
  Widget build(BuildContext context) {
    final color = selected ? AppTheme.accent : AppTheme.muted;
    return Opacity(
      opacity: enabled ? 1 : 0.48,
      child: Card(
        child: InkWell(
          borderRadius: BorderRadius.circular(20),
          onTap: enabled ? onTap : null,
          child: Padding(
            padding: const EdgeInsets.all(17),
            child: Row(children: [
              Container(
                width: 48, height: 48,
                decoration: BoxDecoration(color: color.withValues(alpha: 0.12), borderRadius: BorderRadius.circular(14)),
                child: Icon(icon, color: color),
              ),
              const SizedBox(width: 13),
              Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(title, style: const TextStyle(fontWeight: FontWeight.w700)),
                const SizedBox(height: 5),
                Text(description, style: const TextStyle(color: AppTheme.muted, fontSize: 12, height: 1.4)),
              ])),
              if (selected) const Icon(Icons.check_circle, color: AppTheme.accent),
              if (!enabled) const Text('Coming soon', style: TextStyle(color: AppTheme.warning, fontSize: 11)),
            ]),
          ),
        ),
      ),
    );
  }
}
