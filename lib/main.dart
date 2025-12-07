import 'package:flutter/material.dart';
import 'package:live_app_with_map/gps_home_screen.dart';
import 'package:live_app_with_map/track_screen.dart';

import 'home_screen.dart';

void main(){
  runApp(MapApp());
}

class MapApp extends StatelessWidget {
  const MapApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: TrackerScreen(),
    );
  }
}
