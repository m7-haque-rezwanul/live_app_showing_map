import 'dart:async';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:geolocator/geolocator.dart';

class TrackerScreen extends StatefulWidget {
  const TrackerScreen({super.key});

  @override
  State<TrackerScreen> createState() => _TrackerScreenState();
}

class _TrackerScreenState extends State<TrackerScreen> {
  GoogleMapController? _mapController;

  LatLng? _currentLatLng;
  LatLng? _previousLatLng;

  final List<LatLng> _polylineCoordinates = [];
  final Set<Polyline> _polylines = {};
  final Set<Marker> _markers = {};

  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _initLocationUpdates();
  }


  Future<void> _initLocationUpdates() async {
    bool permission = await _handlePermission();
    if (!permission) return;

    _start10SecTracking();
  }


  Future<bool> _handlePermission() async {
    LocationPermission permission = await Geolocator.checkPermission();

    if (permission == LocationPermission.denied ||
        permission == LocationPermission.deniedForever) {
      permission = await Geolocator.requestPermission();
    }

    return permission == LocationPermission.always ||
        permission == LocationPermission.whileInUse;
  }


  void _start10SecTracking() async {
    await _updateLocation();

    _timer = Timer.periodic(const Duration(seconds: 10), (timer) {
      _updateLocation();
    });
  }


  Future<void> _updateLocation() async {
    Position pos = await Geolocator.getCurrentPosition();
    LatLng newPos = LatLng(pos.latitude, pos.longitude);

    setState(() {
      _previousLatLng = _currentLatLng;
      _currentLatLng = newPos;
    });


    if (_mapController != null) {
      _mapController!.animateCamera(
        CameraUpdate.newLatLngZoom(newPos, 17),
      );
    }

    _updateMarker(newPos, pos);


    if (_previousLatLng != null) {
      _polylineCoordinates.add(newPos);
      _updatePolyline();
    }
  }


  void _updateMarker(LatLng newPos, Position pos) {
    _markers.clear();

    _markers.add(
      Marker(
        markerId: const MarkerId("current_location"),
        position: newPos,
        infoWindow: InfoWindow(
          title: "My Current Location",
          snippet: "${pos.latitude}, ${pos.longitude}",
        ),
        icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueBlue),
      ),
    );
    setState(() {});
  }


  void _updatePolyline() {
    _polylines.clear();

    _polylines.add(
      Polyline(
        polylineId: const PolylineId("route"),
        color: Colors.blue,
        width: 5,
        points: _polylineCoordinates,
      ),
    );

    setState(() {});
  }

  @override
  void dispose() {
    _timer?.cancel();
    _mapController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Real-Time Location Tracker")),

      body: _currentLatLng == null
          ? const Center(child: CircularProgressIndicator())
          : GoogleMap(
        initialCameraPosition: CameraPosition(
          target: _currentLatLng!,
          zoom: 16,
        ),
        myLocationEnabled: true,
        zoomControlsEnabled: true,
        markers: _markers,
        polylines: _polylines,
        onMapCreated: (controller) => _mapController = controller,
      ),
    );
  }
}
