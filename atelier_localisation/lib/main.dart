import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: LocalisationPage(),
    );
  }
}

class LocalisationPage extends StatefulWidget {
  const LocalisationPage({super.key});

  @override
  State<LocalisationPage> createState() => _LocalisationPageState();
}

class _LocalisationPageState extends State<LocalisationPage> {
  Position? _currentLocation;
  bool _rechercheEnCours = false;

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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Atelier localisation')),
      body: Column(
        children: [
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              (_currentLocation != null)
                  ? Text(_currentLocation!.latitude.toString())
                  : const Text("0.0"),
              (_currentLocation != null)
                  ? Text(_currentLocation!.longitude.toString())
                  : const Text("0.0"),
            ],
          ),
          const SizedBox(height: 16),
          TextButton.icon(
            onPressed: _rechercheEnCours ? null : getCurrentLocation,
            icon: const Icon(Icons.location_on),
            label: Text(
                _rechercheEnCours ? "Recherche..." : "Position courante"),
          ),
        ],
      ),
    );
  }
}
