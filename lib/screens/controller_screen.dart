import 'package:flutter/material.dart';
import '../services/vehicle_state.dart';
import '../theme/app_theme.dart';
import '../widgets/joystick.dart';

class ControllerScreen extends StatelessWidget {
  final VehicleState state;
  const ControllerScreen({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (context, constraints) {
      final landscape = MediaQuery.orientationOf(context) == Orientation.landscape;
      final wide = constraints.maxWidth >= 600;
      final diameter = landscape
          ? (constraints.maxHeight - 175).clamp(115.0, 160.0).toDouble()
          : (constraints.maxWidth * 0.43).clamp(140.0, 180.0).toDouble();
      final enabled = state.isConnected && state.isPoweredOn;
      return SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: EdgeInsets.fromLTRB(wide ? 28 : 16, landscape ? 7 : 16, wide ? 28 : 16, 14),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            const Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('Controller', style: TextStyle(fontSize: 27, fontWeight: FontWeight.w800, color: Color(0xFF17212F))),
              SizedBox(height: 3),
              Text('Touch and hold to drive. Release to stop.', style: TextStyle(color: AppTheme.muted, fontSize: 12)),
            ])),
            _StatusPill(connected: state.isConnected),
          ]),
          SizedBox(height: landscape ? 8 : 16),
          Card(child: Padding(
            padding: EdgeInsets.symmetric(horizontal: landscape ? 10 : 14, vertical: landscape ? 8 : 14),
            child: Column(children: [
              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                const Text('MANUAL DRIVE', style: TextStyle(fontSize: 11, letterSpacing: 1, fontWeight: FontWeight.w800, color: AppTheme.muted)),
                Text('Max speed ${state.maxSpeed}%', style: const TextStyle(fontSize: 11, color: AppTheme.muted)),
              ]),
              SizedBox(height: landscape ? 6 : 12),
              Opacity(opacity: enabled ? 1 : 0.4, child: IgnorePointer(ignoring: !enabled, child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Joystick(diameter: diameter, onDirection: state.setDirection, onRelease: state.stopVehicle),
                  SizedBox(width: landscape ? 18 : 22),
                  _MovementButtons(
                    compact: landscape,
                    onForward: () => state.setDirection('FORWARD'),
                    onBackward: () => state.setDirection('BACKWARD'),
                    onRelease: state.stopVehicle,
                  ),
                ],
              ))),
              SizedBox(height: landscape ? 6 : 12),
              Row(children: [
                const Icon(Icons.radio_button_checked, size: 13, color: AppTheme.accent),
                const SizedBox(width: 7),
                Expanded(child: Text('Current command: ${state.currentDirection}', style: const TextStyle(fontSize: 12, color: AppTheme.muted))),
                if (!enabled) const Text('Connect and power on', style: TextStyle(fontSize: 10, color: AppTheme.warning, fontWeight: FontWeight.w600)),
              ]),
            ]),
          )),
          SizedBox(height: landscape ? 8 : 12),
          SizedBox(width: double.infinity, height: landscape ? 44 : 52, child: FilledButton.icon(
            onPressed: state.stopVehicle,
            icon: const Icon(Icons.stop_circle_outlined, size: 22),
            label: const Text('EMERGENCY STOP', style: TextStyle(fontWeight: FontWeight.w800, letterSpacing: 0.7)),
            style: FilledButton.styleFrom(backgroundColor: AppTheme.danger, foregroundColor: Colors.white, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14))),
          )),
          if (!enabled && !landscape) const Padding(
            padding: EdgeInsets.only(top: 9),
            child: Center(child: Text('Connect the car and turn it on to enable driving controls.', textAlign: TextAlign.center, style: TextStyle(color: AppTheme.warning, fontSize: 12))),
          ),
        ]),
      );
    });
  }
}

class _MovementButtons extends StatelessWidget {
  final bool compact;
  final VoidCallback onForward;
  final VoidCallback onBackward;
  final VoidCallback onRelease;
  const _MovementButtons({required this.compact, required this.onForward, required this.onBackward, required this.onRelease});

  @override
  Widget build(BuildContext context) {
    final size = compact ? 62.0 : 68.0;
    return Column(mainAxisSize: MainAxisSize.min, children: [
      _HoldArrowButton(size: size, icon: Icons.keyboard_arrow_up_rounded, label: 'FORWARD', onPress: onForward, onRelease: onRelease, primary: true),
      SizedBox(height: compact ? 7 : 10),
      _HoldArrowButton(size: size, icon: Icons.keyboard_arrow_down_rounded, label: 'BACKWARD', onPress: onBackward, onRelease: onRelease, primary: false),
    ]);
  }
}

class _HoldArrowButton extends StatelessWidget {
  final double size;
  final IconData icon;
  final String label;
  final bool primary;
  final VoidCallback onPress;
  final VoidCallback onRelease;
  const _HoldArrowButton({required this.size, required this.icon, required this.label, required this.primary, required this.onPress, required this.onRelease});

  @override
  Widget build(BuildContext context) {
    final bg = primary ? AppTheme.accent : AppTheme.surfaceLight;
    final fg = primary ? Colors.white : const Color(0xFF344054);
    return Listener(
        behavior: HitTestBehavior.opaque,
        onPointerDown: (_) => onPress(),
        onPointerUp: (_) => onRelease(),
        onPointerCancel: (_) => onRelease(),
        child: Container(
        width: size + 12,
        height: size,
        decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(15), border: Border.all(color: primary ? AppTheme.accent : AppTheme.border)),
        child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          Icon(icon, size: 33, color: fg),
          Text(label, style: TextStyle(fontSize: 8, fontWeight: FontWeight.w800, color: fg, letterSpacing: 0.2)),
        ]),
        ),
    );
  }
}

class _StatusPill extends StatelessWidget {
  final bool connected;
  const _StatusPill({required this.connected});
  @override
  Widget build(BuildContext context) {
    final color = connected ? AppTheme.accent : AppTheme.warning;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
      decoration: BoxDecoration(color: color.withValues(alpha: 0.10), borderRadius: BorderRadius.circular(30)),
      child: Row(mainAxisSize: MainAxisSize.min, children: [
        Icon(Icons.circle, size: 7, color: color),
        const SizedBox(width: 6),
        Text(connected ? 'CONNECTED' : 'OFFLINE', style: TextStyle(fontSize: 9, fontWeight: FontWeight.w800, color: color)),
      ]),
    );
  }
}
