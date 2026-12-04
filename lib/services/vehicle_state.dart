
import 'package:flutter/foundation.dart';

import '../models/driving_mode.dart';
import '../models/vehicle_data.dart';
import 'bluetooth_service.dart';

class VehicleState extends ChangeNotifier {
  final BluetoothService bluetooth = BluetoothService();

  bool isConnected = false;
  bool isPoweredOn = false;
  bool isMoving = false;
  bool isLoadingDevices = false;
  bool isConnecting = false;

  int maxSpeed = 70;
  String currentDirection = 'STOP';
  DrivingMode activeMode = DrivingMode.manual;

  List<Map<String, String>> pairedDevices = [];

  String? connectedDeviceName;
  String? connectedDeviceAddress;
  String? bluetoothError;

  VehicleData data = const VehicleData(
    batteryPercent: 86,
    speedPercent: 0,
    distanceCm: 42,
    batteryVoltage: 7.8,
    leftLineDetected: false,
    centerLineDetected: true,
    rightLineDetected: false,
    obstacleDetected: false,
  );

  Future<void> loadPairedDevices() async {
  // Prevent multiple permission requests at the same time
  if (isLoadingDevices) return;

  isLoadingDevices = true;
  bluetoothError = null;
  notifyListeners();

  try {
    final permissionGranted = await bluetooth.requestPermissions();

    if (!permissionGranted) {
      bluetoothError = 'Bluetooth permission was not granted.';
      return;
    }

    pairedDevices = await bluetooth.getPairedDevices();

    if (pairedDevices.isEmpty) {
      bluetoothError = 'No paired Bluetooth devices found.';
    }
  } catch (e) {
    bluetoothError = 'Could not load Bluetooth devices: $e';
  } finally {
    isLoadingDevices = false;
    notifyListeners();
  }
}

  Future<void> connectToDevice(
    String address,
    String name,
  ) async {
    if (isConnecting || isConnected) return;

    isConnecting = true;
    bluetoothError = null;
    notifyListeners();

    try {
      final connected = await bluetooth.connect(address);

      if (connected) {
        isConnected = true;
        connectedDeviceName = name;
        connectedDeviceAddress = address;
        isPoweredOn = false;
        currentDirection = 'STOP';
        isMoving = false;
      } else {
        bluetoothError = 'Connection failed. Check the HC-06 module.';
      }
    } catch (e) {
      bluetoothError = 'Bluetooth connection error: $e';
    } finally {
      isConnecting = false;
      notifyListeners();
    }
  }

  Future<void> disconnectBluetooth() async {
    try {
      await bluetooth.disconnect();
    } catch (e) {
      bluetoothError = 'Disconnection error: $e';
    } finally {
      isConnected = false;
      isPoweredOn = false;
      connectedDeviceName = null;
      connectedDeviceAddress = null;
      currentDirection = 'STOP';
      isMoving = false;
      notifyListeners();
    }
  }

  void togglePower() {
    if (!isConnected) return;
    isPoweredOn = !isPoweredOn;
    if (!isPoweredOn) stopVehicle();
    notifyListeners();
  }

  void setDirection(String direction) {
    if (!isConnected || !isPoweredOn) return;
    currentDirection = direction;
    isMoving = direction != 'STOP';
    notifyListeners();
  }

  void stopVehicle() {
    currentDirection = 'STOP';
    isMoving = false;
    notifyListeners();
  }

  void setMode(DrivingMode mode) {
    if (mode == DrivingMode.autonomous) return;
    activeMode = mode;
    stopVehicle();
    notifyListeners();
  }

  void setMaxSpeed(int value) {
    maxSpeed = value;
    notifyListeners();
  }
}
