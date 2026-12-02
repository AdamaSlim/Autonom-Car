import 'package:flutter/material.dart';
import 'services/vehicle_state.dart';
import 'theme/app_theme.dart';
import 'screens/main_navigation.dart';

class RoadBotApp extends StatefulWidget {
  const RoadBotApp({super.key});

  @override
  State<RoadBotApp> createState() => _RoadBotAppState();
}

class _RoadBotAppState extends State<RoadBotApp> {
  late final VehicleState vehicleState;

  @override
  void initState() {
    super.initState();
    vehicleState = VehicleState();
  }

  @override
  void dispose() {
    vehicleState.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: vehicleState,
      builder: (context, _) {
        return MaterialApp(
          title: 'RoadBot',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.lightTheme,
          home: MainNavigation(vehicleState: vehicleState),
        );
      },
    );
  }
}
