class Pharmacie {
  final String nom;
  final String quartier;
  final double latitude;
  final double longitude;
  final String adresse;
  final String contact;

  Pharmacie({
    required this.nom,
    required this.quartier,
    required this.latitude,
    required this.longitude,
    required this.adresse,
    required this.contact,
  });

  factory Pharmacie.fromJson(Map<String, dynamic> fields) {
    return Pharmacie(
      nom: (fields['pharmacie'] ?? fields['pharmacie... '] ?? '') as String,
      quartier: (fields['quartier'] ?? '') as String,
      latitude: double.parse(fields['latitude'] as String),
      longitude: double.parse(fields['longitude'] as String),
      adresse: (fields['adresse'] ?? '') as String,
      contact: (fields['contact'] ?? '') as String,
    );
  }
}
