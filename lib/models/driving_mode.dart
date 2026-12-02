enum DrivingMode {
  manual,
  obstacleAvoidance,
  lineFollowing,
  autonomous,
}

extension DrivingModeLabel on DrivingMode {
  String get label {
    switch (this) {
      case DrivingMode.manual:
        return 'Manual';
      case DrivingMode.obstacleAvoidance:
        return 'Obstacle Avoidance';
      case DrivingMode.lineFollowing:
        return 'Line Following';
      case DrivingMode.autonomous:
        return 'Autonomous';
    }
  }

  String get description {
    switch (this) {
      case DrivingMode.manual:
        return 'Direct control from your phone.';
      case DrivingMode.obstacleAvoidance:
        return 'The car detects obstacles ahead.';
      case DrivingMode.lineFollowing:
        return 'The car follows a line on the ground.';
      case DrivingMode.autonomous:
        return 'Feature planned for a future version.';
    }
  }
}
