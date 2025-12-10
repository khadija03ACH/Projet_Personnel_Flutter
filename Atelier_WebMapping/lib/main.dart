import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'services/pharmacie_service.dart';
import 'model/pharmacie.dart';


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Atelier WebMapping',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const MapPage(),
    );
  }
}

class MapPage extends StatefulWidget {
  const MapPage({super.key});

  @override
  State<MapPage> createState() => _MapPageState();
}

class _MapPageState extends State<MapPage> {
  final PharmacieService _service = PharmacieService();
  late Future<List<Pharmacie>> _futurePharmacies;

  @override
  void initState() {
    super.initState();
    _futurePharmacies = _service.fetchPharmacies();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('WebMapping EMSI')),
      body: FutureBuilder<List<Pharmacie>>(
        future: _futurePharmacies,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text('Erreur : ${snapshot.error}'));
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text('Aucune pharmacie'));
          }

          final pharmacies = snapshot.data!;

          final markers = pharmacies.map((p) {
            return Marker(
              width: 80,
              height: 80,
              point: LatLng(p.latitude, p.longitude),
              child: Tooltip(
                message: '${p.nom}\n${p.adresse}\n${p.contact}',
                child: const Icon(Icons.local_pharmacy,
                    size: 40, color: Colors.red),
              ),
            );
          }).toList();

          return FlutterMap(
            options: const MapOptions(
              initialCenter: LatLng(48.8078, 2.2360), // zone Meudon
              initialZoom: 13,
            ),
            children: [
              TileLayer(
                urlTemplate:
                'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                userAgentPackageName: 'ma.emsi.atelier_webmapping',
              ),
              MarkerLayer(markers: markers),
            ],
          );
        },
      ),
    );
  }
}