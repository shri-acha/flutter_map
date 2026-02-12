import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:url_launcher/url_launcher.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
    home: Scaffold(
    body: FlutterMap(
      options: MapOptions(
        initialCenter: LatLng(51.509364, -0.128928), // Center the map over London, UK
        initialZoom: 9.2,
      ),
      children: [
        TileLayer( 
          urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
          userAgentPackageName: 'Map/0.1 (+https://github.com/shri-acha/Map; contact: happy.irhs@gmail.com)',
        ),
        RichAttributionWidget( 
          attributions: [
            TextSourceAttribution(
              'OpenStreetMap contributors',
              onTap: () => launchUrl(Uri.parse('https://openstreetmap.org/copyright')), // (external)
            ),
          ],
        ),
      ],
    )
  )
);
  }
}
