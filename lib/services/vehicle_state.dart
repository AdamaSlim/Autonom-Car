import 'package:flutter/foundation.dart';
import '../models/driving_mode.dart';
import '../models/vehicle_data.dart';

class VehicleState extends ChangeNotifier {
  bool isConnected = false;
  bool isPoweredOn = false;
  bool isMoving = false;
  int maxSpeed = 70;
  String currentDirection = 'STOP';
  DrivingMode activeMode = DrivingMode.manual;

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

  void toggleConnection() {
    isConnected = !isConnected;
    if (!isConnected) {
      stopVehicle();
      isPoweredOn = false;
    }
    notifyListeners();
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
