import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class BisligMapWidget extends StatefulWidget {
  @override
  _BisligMapWidgetState createState() => _BisligMapWidgetState();
}

class _BisligMapWidgetState extends State<BisligMapWidget> {
  late GoogleMapController mapController;

  final LatLng bisligCityLatLng =
      LatLng(8.2106, 126.3167); // Bislig City coordinates

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Bislig City Map')),
      body: GoogleMap(
        onMapCreated: (GoogleMapController controller) {
          mapController = controller;
        },
        initialCameraPosition: CameraPosition(
          target: bisligCityLatLng,
          zoom: 14.0,
        ),
        markers: {
          Marker(
            markerId: MarkerId('bisligCity'),
            position: bisligCityLatLng,
            infoWindow: InfoWindow(title: 'Bislig City'),
          ),
        },
      ),
    );
  }
}
