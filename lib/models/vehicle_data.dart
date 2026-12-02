class VehicleData {
  final int batteryPercent;
  final double speedPercent;
  final double distanceCm;
  final double batteryVoltage;
  final bool leftLineDetected;
  final bool centerLineDetected;
  final bool rightLineDetected;
  final bool obstacleDetected;

  const VehicleData({
    required this.batteryPercent,
    required this.speedPercent,
    required this.distanceCm,
    required this.batteryVoltage,
    required this.leftLineDetected,
    required this.centerLineDetected,
    required this.rightLineDetected,
    required this.obstacleDetected,
  });
}
