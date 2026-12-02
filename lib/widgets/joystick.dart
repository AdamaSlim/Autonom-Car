import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class Joystick extends StatefulWidget {
  final ValueChanged<String> onDirection;
  final VoidCallback onRelease;
  final double diameter;
  const Joystick({super.key, required this.onDirection, required this.onRelease, this.diameter = 180});
  @override
  State<Joystick> createState() => _JoystickState();
}

class _JoystickState extends State<Joystick> {
  Offset knobPosition = Offset.zero;
  double get radius => widget.diameter / 2;
  double get knobRadius => (widget.diameter * 0.15).clamp(21.0, 28.0);

  void _update(Offset localPosition) {
    final center = Offset(radius, radius);
    var delta = localPosition - center;
    if (delta.distance > radius - knobRadius) delta = Offset.fromDirection(delta.direction, radius - knobRadius);
    setState(() => knobPosition = delta);
    if (delta.distance < radius * 0.18) {
      widget.onDirection('STOP');
    } else if (delta.dy.abs() > delta.dx.abs()) {
      widget.onDirection(delta.dy < 0 ? 'FORWARD' : 'BACKWARD');
    } else {
      widget.onDirection(delta.dx < 0 ? 'LEFT' : 'RIGHT');
    }
  }

  void _release() {
    setState(() => knobPosition = Offset.zero);
    widget.onRelease();
  }

  @override
  Widget build(BuildContext context) => GestureDetector(
    onPanStart: (details) => _update(details.localPosition),
    onPanUpdate: (details) => _update(details.localPosition),
    onPanEnd: (_) => _release(),
    onPanCancel: _release,
    child: SizedBox(width: widget.diameter, height: widget.diameter, child: Stack(alignment: Alignment.center, children: [
      Container(width: widget.diameter, height: widget.diameter, decoration: BoxDecoration(shape: BoxShape.circle, color: AppTheme.surfaceLight, border: Border.all(color: AppTheme.border, width: 2))),
      Icon(Icons.open_with, color: const Color(0xFFB0BAC7), size: widget.diameter * 0.28),
      Transform.translate(offset: knobPosition, child: Container(
        width: knobRadius * 2,
        height: knobRadius * 2,
        decoration: BoxDecoration(shape: BoxShape.circle, color: AppTheme.accent, boxShadow: [BoxShadow(color: AppTheme.accent.withValues(alpha: 0.22), blurRadius: 16)]),
        child: Icon(Icons.gamepad, color: Colors.white, size: knobRadius * 0.9),
      )),
    ])),
  );
}
