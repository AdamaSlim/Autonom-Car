import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class ConnectionBadge extends StatelessWidget {
  final bool connected;
  const ConnectionBadge({super.key, required this.connected});

  @override
  Widget build(BuildContext context) {
    final color = connected ? AppTheme.accent : AppTheme.warning;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 8),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: color.withValues(alpha: 0.35)),
      ),
      child: Row(mainAxisSize: MainAxisSize.min, children: [
        Icon(Icons.circle, size: 8, color: color),
        const SizedBox(width: 7),
        Text(connected ? 'Connected' : 'Disconnected',
            style: TextStyle(color: color, fontSize: 12, fontWeight: FontWeight.w600)),
      ]),
    );
  }
}
