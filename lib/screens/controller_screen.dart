import 'package:flutter/material.dart';

import '../services/vehicle_state.dart';
import '../theme/app_theme.dart';
import '../widgets/joystick.dart';

class ControllerScreen extends StatelessWidget {
  final VehicleState state;

  const ControllerScreen({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final landscape =
            MediaQuery.orientationOf(context) == Orientation.landscape;

        final enabled = state.isConnected && state.isPoweredOn;

        return Padding(
          padding: EdgeInsets.fromLTRB(
            landscape ? 16 : 14,
            landscape ? 8 : 12,
            landscape ? 16 : 14,
            landscape ? 8 : 12,
          ),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _StatusPill(connected: state.isConnected),
                  Text(
                    'MAX ${state.maxSpeed}%',
                    style: const TextStyle(
                      color: AppTheme.muted,
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              Expanded(
                child: LayoutBuilder(
                  builder: (context, controlConstraints) {
                    final halfWidth = controlConstraints.maxWidth / 2;

                    final diameter = ([
                      halfWidth - 8,
                      controlConstraints.maxHeight * 0.80,
                      180.0,
                    ].reduce((a, b) => a < b ? a : b))
                        .clamp(88.0, 180.0)
                        .toDouble();

                    final buttonSize = (controlConstraints.maxHeight * 0.30)
                        .clamp(46.0, 72.0)
                        .toDouble();

                    return Opacity(
                      opacity: enabled ? 1 : 0.4,
                      child: IgnorePointer(
                        ignoring: !enabled,
                        child: Row(
                          children: [
                            Expanded(
                              child: Align(
                                alignment: Alignment.centerLeft,
                                child: Joystick(
                                  diameter: diameter,
                                  onDirection: state.setDirection,
                                  onRelease: state.stopVehicle,
                                ),
                              ),
                            ),
                            Expanded(
                              child: Align(
                                alignment: Alignment.centerRight,
                                child: _MovementButtons(
                                  size: buttonSize,
                                  onForward: () =>
                                      state.setDirection('FORWARD'),
                                  onBackward: () =>
                                      state.setDirection('BACKWARD'),
                                  onRelease: state.stopVehicle,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
              Row(
                children: [
                  const Icon(
                    Icons.radio_button_checked,
                    size: 13,
                    color: AppTheme.accent,
                  ),
                  const SizedBox(width: 7),
                  Expanded(
                    child: Text(
                      state.currentDirection,
                      style: const TextStyle(
                        fontSize: 12,
                        color: AppTheme.muted,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  if (!enabled)
                    const Text(
                      'OFFLINE',
                      style: TextStyle(
                        fontSize: 10,
                        color: AppTheme.warning,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 7),
              SizedBox(
                width: double.infinity,
                height: landscape ? 42 : 50,
                child: FilledButton.icon(
                  onPressed: state.stopVehicle,
                  icon: const Icon(
                    Icons.stop_circle_outlined,
                    size: 22,
                  ),
                  label: const Text(
                    'STOP',
                    style: TextStyle(
                      fontWeight: FontWeight.w800,
                      letterSpacing: 1,
                    ),
                  ),
                  style: FilledButton.styleFrom(
                    backgroundColor: AppTheme.danger,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _MovementButtons extends StatelessWidget {
  final double size;
  final VoidCallback onForward;
  final VoidCallback onBackward;
  final VoidCallback onRelease;

  const _MovementButtons({
    required this.size,
    required this.onForward,
    required this.onBackward,
    required this.onRelease,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        _HoldArrowButton(
          size: size,
          icon: Icons.keyboard_arrow_up_rounded,
          onPress: onForward,
          onRelease: onRelease,
          primary: true,
        ),
        const SizedBox(height: 10),
        _HoldArrowButton(
          size: size,
          icon: Icons.keyboard_arrow_down_rounded,
          onPress: onBackward,
          onRelease: onRelease,
          primary: false,
        ),
      ],
    );
  }
}

class _HoldArrowButton extends StatelessWidget {
  final double size;
  final IconData icon;
  final bool primary;
  final VoidCallback onPress;
  final VoidCallback onRelease;

  const _HoldArrowButton({
    required this.size,
    required this.icon,
    required this.primary,
    required this.onPress,
    required this.onRelease,
  });

  @override
  Widget build(BuildContext context) {
    final background = primary ? AppTheme.accent : AppTheme.surfaceLight;

    final foreground = primary ? Colors.white : const Color(0xFF344054);

    return Listener(
      behavior: HitTestBehavior.opaque,
      onPointerDown: (_) => onPress(),
      onPointerUp: (_) => onRelease(),
      onPointerCancel: (_) => onRelease(),
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          color: background,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: primary ? AppTheme.accent : AppTheme.border,
          ),
        ),
        child: Icon(
          icon,
          size: size * 0.65,
          color: foreground,
        ),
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
      padding: const EdgeInsets.symmetric(
        horizontal: 10,
        vertical: 7,
      ),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.10),
        borderRadius: BorderRadius.circular(30),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.circle, size: 7, color: color),
          const SizedBox(width: 6),
          Text(
            connected ? 'CONNECTED' : 'OFFLINE',
            style: TextStyle(
              fontSize: 9,
              fontWeight: FontWeight.w800,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}
