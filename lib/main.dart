import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:url_launcher/url_launcher.dart';

void main() {
  runApp(MyMap(title:"Entry Point"));
}


class MyMap extends StatefulWidget {
  final title;
  MyMap({super.key,this.title});
  @override
  State<MyMap> createState() => MyMapState();
}

class MyMapState extends State<MyMap> {
  int _counter=0;
  late String title = widget.title;
  @override
  Widget build(BuildContext context) {
        return MaterialApp(
        home: Scaffold(
        appBar: AppBar(title: Text(title)),
        body: FlutterMap(
          options: MapOptions(
            initialCenter: LatLng(51.509364, -0.128928), // Center the map over London, UK
            initialZoom: 9.2,
          ),
          children: [
            TileLayer( 
              urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
              userAgentPackageName: 'my_flutter_map/0.1 (+https://github.com/shri-acha/flutter_map; contact: happy.irhs@gmail.com)',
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
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () => setState(() => _counter++),
          tooltip: 'Add Layer',
          child: const Icon(Icons.add),
        ),
      )
    );
  }
}
