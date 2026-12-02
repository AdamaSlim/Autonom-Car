import 'package:flutter/material.dart';
import '../services/vehicle_state.dart';
import '../theme/app_theme.dart';
import '../widgets/section_title.dart';

class SettingsScreen extends StatelessWidget {
  final VehicleState state;
  const SettingsScreen({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 24),
      children: [
        const Text('Settings', style: TextStyle(fontSize: 28, fontWeight: FontWeight.w800)),
        const SizedBox(height: 5),
        const Text('Connection and safety settings.', style: TextStyle(color: AppTheme.muted)),
        const SizedBox(height: 24),
        const SectionTitle(title: 'Bluetooth connection'),
        const SizedBox(height: 10),
        Card(child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(children: [
            Row(children: [
              const Icon(Icons.bluetooth, color: AppTheme.blue, size: 27),
              const SizedBox(width: 12),
              Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                const Text('RoadBot', style: TextStyle(fontWeight: FontWeight.w700)),
                const SizedBox(height: 4),
                Text(state.isConnected ? 'Connected (simulation)' : 'No device connected',
                    style: const TextStyle(color: AppTheme.muted, fontSize: 12)),
              ])),
              const Icon(Icons.circle, size: 9, color: AppTheme.warning),
            ]),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: state.toggleConnection,
                icon: Icon(state.isConnected ? Icons.link_off : Icons.bluetooth_searching),
                label: Text(state.isConnected ? 'Disconnect' : 'Search / Connect'),
              ),
            ),
            const SizedBox(height: 7),
            const Text('Real Bluetooth connection will be added after verifying the HC-05 / HC-06 module.',
                style: TextStyle(color: AppTheme.muted, fontSize: 11)),
          ]),
        )),
        const SizedBox(height: 22),
        const SectionTitle(title: 'Maximum speed'),
        Card(child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(children: [
              const Text('Speed limit'),
              const Spacer(),
              Text('${state.maxSpeed}%', style: const TextStyle(color: AppTheme.accent, fontWeight: FontWeight.w700)),
            ]),
            Slider(
              value: state.maxSpeed.toDouble(),
              min: 20,
              max: 100,
              divisions: 16,
              label: '${state.maxSpeed}%',
              onChanged: (value) => state.setMaxSpeed(value.round()),
            ),
          ]),
        )),
        const SizedBox(height: 22),
        const SectionTitle(title: 'Safety'),
        Card(child: Column(children: const [
          SwitchListTile(
            value: true,
            onChanged: null,
            secondary: Icon(Icons.pan_tool_alt, color: AppTheme.accent),
            title: Text('Stop if connection is lost'),
            subtitle: Text('The car must stop automatically.', style: TextStyle(fontSize: 11, color: AppTheme.muted)),
          ),
          Divider(height: 1, color: AppTheme.border),
          SwitchListTile(
            value: true,
            onChanged: null,
            secondary: Icon(Icons.gamepad, color: AppTheme.accent),
            title: Text('Stop when joystick is released'),
            subtitle: Text('A STOP command will be sent when the joystick is released.', style: TextStyle(fontSize: 11, color: AppTheme.muted)),
          ),
        ])),
        const SizedBox(height: 16),
        const Text('These safety options are shown in the interface. They must also be implemented in the Arduino firmware.',
            style: TextStyle(color: AppTheme.muted, fontSize: 12)),
      ],
    );
  }
}
