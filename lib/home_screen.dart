import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late GoogleMapController _mapController;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Home"),),
      body: GoogleMap(
        mapType: MapType.normal,
          myLocationEnabled: true,
          myLocationButtonEnabled: true,
          zoomControlsEnabled: true,
          zoomGesturesEnabled: true,
          trafficEnabled: true,
          onTap: (LatLng latLng){
          print('Tapped on $latLng');
          },
          onLongPress: (LatLng latLng){
            print('Long Tapped on $latLng');
          },
          initialCameraPosition: CameraPosition(
          zoom: 16,
          target: LatLng(23.793658483514, 90.40683698304692),
          ),
        onMapCreated: (GoogleMapController controller){
        _mapController=controller;
        },
        markers: <Marker>{
          Marker(
            markerId: MarkerId("Office"),
            position: LatLng(23.795285011504653, 90.40711339563131),
            icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueOrange),
            onTap: (){
              print("on tap at my office location");
            },
            infoWindow: InfoWindow(
              title: "My Office",
              onTap: (){}
            ),
            draggable: true,
            onDragStart: (LatLng startLatlng){
              print("Drag start : $startLatlng");
            },
            onDragEnd: (LatLng startLatlng){
              print("Drag end : $startLatlng");
            },
          ),
          Marker(
            markerId: MarkerId("Office"),
            position: LatLng(23.802865820721614, 90.40861710906029),
            icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueRed),
            onTap: (){
              print("on tap at my home location");
            },
            infoWindow: InfoWindow(
                title: "My Home",
                onTap: (){}
            ),
            draggable: true,
            onDragStart: (LatLng startLatlng){
              print("Drag start : $startLatlng");
            },
            onDragEnd: (LatLng startLatlng){
              print("Drag end : $startLatlng");
            },
          ),

        },
        circles: <Circle>{
          Circle(
            circleId: CircleId("Home-Circle"),
            center: LatLng(23.802865820721614, 90.40861710906029),
            radius: 100,
            strokeColor: Colors.pink,
            strokeWidth: 3,
            fillColor: Colors.pink.withOpacity(0.1),
            visible: true,
            onTap: (){
              print("tapped on circle");
            },
            consumeTapEvents: true,

          ),
          Circle(
            circleId: CircleId("Random-Circle"),
            center: LatLng(23.80876279044805, 90.40945898741484),
            radius: 100,
            strokeColor: Colors.blue,
            strokeWidth: 3,
            fillColor: Colors.blue.withOpacity(0.1),
            visible: true,
            onTap: (){
              print("tapped on circle");
            },
            consumeTapEvents: true,

          ),
        },
        polylines: <Polyline>{
          Polyline(
            polylineId: PolylineId("home-to-office-line"),
            points:[
              LatLng(23.802865820721614, 90.40861710906029),
              LatLng(23.795285011504653, 90.40711339563131),
              LatLng(23.796237238443183, 90.41255727410316),
              LatLng(23.796237238443183, 90.41255727410316),
              LatLng(23.801399205475516, 90.41293177753687),

            ],
            color: Colors.purple,
            width: 4,
            startCap: Cap.roundCap,
            endCap: Cap.squareCap,
            onTap: (){},
            consumeTapEvents: true,

          )
        },
        polygons: <Polygon>{
          Polygon(
            polygonId: PolygonId("random-polygon"),
            points: [
             LatLng(23.788664819030573, 90.40694139897823),
             LatLng(23.784166386675828, 90.40868919342756),
             LatLng(23.7877786174873, 90.41075684130192),
             LatLng(23.792555498972833, 90.40854871273041),
            ],
            fillColor: Colors.redAccent.withOpacity(0.2),
            strokeColor: Colors.red,
            strokeWidth: 3,
          ),
        },
      ),
      floatingActionButton: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          FloatingActionButton(onPressed: (){
            _mapController.animateCamera(CameraUpdate.newCameraPosition(CameraPosition(target: LatLng(23.795285011504653, 90.40711339563131),
            zoom: 15,
            ),
            ),
            );
          },
          child: Icon(Icons.factory),
          ),
          FloatingActionButton(onPressed: (){
            _mapController.animateCamera(CameraUpdate.newCameraPosition(
              CameraPosition(
                target: LatLng(23.719435420479336, 90.36848187446594),
                zoom: 15,
              ),
            ),
            );
          },
            child: Icon(Icons.home),
          ),
        ],
      ),
    );
  }
}
