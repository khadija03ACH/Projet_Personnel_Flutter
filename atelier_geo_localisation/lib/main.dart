import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:geolocator/geolocator.dart';
import 'package:latlong2/latlong.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: GeoMapPage(),
    );
  }
}

class GeoMapPage extends StatefulWidget {
  const GeoMapPage({super.key});

  @override
  State<GeoMapPage> createState() => _GeoMapPageState();
}

class _GeoMapPageState extends State<GeoMapPage> {
  Position? _currentLocation;
  bool _rechercheEnCours = false;
  final MapController _controller = MapController();

  @override
  void initState() {
    super.initState();
    getCurrentLocation().then((_) => _moveToCurrentLocation());
  }

  Future<void> getCurrentLocation() async {
    bool serviceEnabled;
    LocationPermission permission;
    Position position;

    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      print("Localisation non activée");
      return;
    }

    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        print("Localisation non autorisée");
        return;
      }
    }

    if (permission == LocationPermission.deniedForever) {
      print("Localisation non autorisée définitivement");
      return;
    }

    setState(() {
      _rechercheEnCours = true;
    });

    position = await Geolocator.getCurrentPosition();

    setState(() {
      _currentLocation = position;
      _rechercheEnCours = false;
    });

    print(position.latitude);
    print(position.longitude);
  }

  void _moveToCurrentLocation() {
    if (_currentLocation != null) {
      _controller.move(
        LatLng(_currentLocation!.latitude, _currentLocation!.longitude),
        18.0,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Géolocalisation')),
      body: Column(
        children: [
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Text(_currentLocation?.latitude.toStringAsFixed(5) ?? '0.0'),
              Text(_currentLocation?.longitude.toStringAsFixed(5) ?? '0.0'),
            ],
          ),
          const SizedBox(height: 8),
          TextButton.icon(
            onPressed: () async {
              await getCurrentLocation();
              _moveToCurrentLocation();
            },
            icon: const Icon(Icons.location_on),
            label: _rechercheEnCours
                ? const Text('Recherche...')
                : const Text('Position courante'),
          ),
          Expanded(
            child: FlutterMap(
              mapController: _controller,
              options: const MapOptions(
                initialCenter: LatLng(31.63139639931016, -8.01278402883554),
                initialZoom: 10,
              ),
              children: [
                TileLayer(
                  urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                  userAgentPackageName: 'ma.emsi.atelier_geoloc',
                ),
                // si tu ajoutes d'autres layers non const, ils restent sans const
              ],
            ),
          ),


        ],
      ),
    );
  }
}
