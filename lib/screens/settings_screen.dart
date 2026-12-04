import 'package:flutter/material.dart';

import '../services/vehicle_state.dart';
import '../theme/app_theme.dart';
import '../widgets/section_title.dart';

class SettingsScreen extends StatefulWidget {
  final VehicleState state;

  const SettingsScreen({super.key, required this.state});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  VehicleState get state => widget.state;

  @override
  void initState() {
    super.initState();
    state.loadPairedDevices();
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 24),
      children: [
        const Text(
          'Settings',
          style: TextStyle(fontSize: 28, fontWeight: FontWeight.w800),
        ),
        const SizedBox(height: 5),
        const Text(
          'Connection and safety settings.',
          style: TextStyle(color: AppTheme.muted),
        ),
        const SizedBox(height: 24),
        const SectionTitle(title: 'Bluetooth connection'),
        const SizedBox(height: 10),

        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(
                      Icons.bluetooth,
                      color: AppTheme.blue,
                      size: 27,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            state.isConnected
                                ? state.connectedDeviceName ?? 'Bluetooth device'
                                : 'No device connected',
                            style: const TextStyle(
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            state.isConnected
                                ? 'Connected'
                                : 'Select a paired device below',
                            style: const TextStyle(
                              color: AppTheme.muted,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Icon(
                      Icons.circle,
                      size: 9,
                      color: state.isConnected
                          ? AppTheme.accent
                          : AppTheme.warning,
                    ),
                  ],
                ),

                if (state.connectedDeviceAddress != null) ...[
                  const SizedBox(height: 8),
                  Text(
                    state.connectedDeviceAddress!,
                    style: const TextStyle(
                      color: AppTheme.muted,
                      fontSize: 11,
                    ),
                  ),
                ],

                const SizedBox(height: 16),

                if (state.isConnected)
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton.icon(
                      onPressed: state.disconnectBluetooth,
                      icon: const Icon(Icons.link_off),
                      label: const Text('Disconnect'),
                    ),
                  )
                else
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton.icon(
                      onPressed: state.isLoadingDevices
                          ? null
                          : state.loadPairedDevices,
                      icon: const Icon(Icons.refresh),
                      label: const Text('Refresh paired devices'),
                    ),
                  ),

                const SizedBox(height: 16),
                const Divider(color: AppTheme.border),
                const SizedBox(height: 8),

                const Text(
                  'Paired devices',
                  style: TextStyle(fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 8),

                if (state.isLoadingDevices)
                  const Center(
                    child: Padding(
                      padding: EdgeInsets.all(16),
                      child: CircularProgressIndicator(),
                    ),
                  )
                else if (state.pairedDevices.isEmpty)
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 12),
                    child: Text(
                      'No paired devices found. Pair the HC-06 in your phone Bluetooth settings first.',
                      style: TextStyle(
                        color: AppTheme.muted,
                        fontSize: 12,
                      ),
                    ),
                  )
                else
                  ...state.pairedDevices.map((device) {
                    final name = device['name'] ?? 'Unknown device';
                    final address = device['address'] ?? '';
                    final isCurrentDevice =
                        address == state.connectedDeviceAddress;

                    return ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: const Icon(
                        Icons.bluetooth,
                        color: AppTheme.blue,
                      ),
                      title: Text(
                        name,
                        style: const TextStyle(fontSize: 14),
                      ),
                      subtitle: Text(
                        address,
                        style: const TextStyle(fontSize: 11),
                      ),
                      trailing: isCurrentDevice
                          ? const Icon(
                              Icons.check_circle,
                              color: AppTheme.accent,
                            )
                          : state.isConnected || state.isConnecting
                              ? null
                              : TextButton(
                                  onPressed: address.isEmpty
                                      ? null
                                      : () => state.connectToDevice(
                                            address,
                                            name,
                                          ),
                                  child: const Text('Connect'),
                                ),
                    );
                  }),

                if (state.isConnecting) ...[
                  const SizedBox(height: 12),
                  const LinearProgressIndicator(),
                  const SizedBox(height: 6),
                  const Text(
                    'Connecting to device...',
                    style: TextStyle(
                      color: AppTheme.muted,
                      fontSize: 12,
                    ),
                  ),
                ],

                if (state.bluetoothError != null) ...[
                  const SizedBox(height: 12),
                  Text(
                    state.bluetoothError!,
                    style: const TextStyle(
                      color: AppTheme.danger,
                      fontSize: 12,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),

        const SizedBox(height: 22),
        const SectionTitle(title: 'Maximum speed'),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Text('Speed limit'),
                    const Spacer(),
                    Text(
                      '${state.maxSpeed}%',
                      style: const TextStyle(
                        color: AppTheme.accent,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
                Slider(
                  value: state.maxSpeed.toDouble(),
                  min: 20,
                  max: 100,
                  divisions: 16,
                  label: '${state.maxSpeed}%',
                  onChanged: (value) => state.setMaxSpeed(value.round()),
                ),
              ],
            ),
          ),
        ),

        const SizedBox(height: 22),
        const SectionTitle(title: 'Safety'),
        Card(
          child: Column(
            children: const [
              SwitchListTile(
                value: true,
                onChanged: null,
                secondary: Icon(
                  Icons.pan_tool_alt,
                  color: AppTheme.accent,
                ),
                title: Text('Stop if connection is lost'),
                subtitle: Text(
                  'The car must stop automatically.',
                  style: TextStyle(
                    fontSize: 11,
                    color: AppTheme.muted,
                  ),
                ),
              ),
              Divider(height: 1, color: AppTheme.border),
              SwitchListTile(
                value: true,
                onChanged: null,
                secondary: Icon(
                  Icons.gamepad,
                  color: AppTheme.accent,
                ),
                title: Text('Stop when joystick is released'),
                subtitle: Text(
                  'A STOP command will be sent when the joystick is released.',
                  style: TextStyle(
                    fontSize: 11,
                    color: AppTheme.muted,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        const Text(
          'Motor commands and safety behavior will be enabled after the Bluetooth communication test and Arduino firmware setup.',
          style: TextStyle(
            color: AppTheme.muted,
            fontSize: 12,
          ),
        ),
      ],
    );
  }
}
