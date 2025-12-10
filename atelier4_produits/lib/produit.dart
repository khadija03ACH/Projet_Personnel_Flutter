import 'package:cloud_firestore/cloud_firestore.dart';

class Produit {
  final String id;
  final String libelle;
  final String description;
  final double prix;
  final String? photoUrl;

  Produit({
    required this.id,
    required this.libelle,
    required this.description,
    required this.prix,
    this.photoUrl,
  });

  factory Produit.fromFirestore(
      QueryDocumentSnapshot<Map<String, dynamic>> doc,
      ) {
    final data = doc.data();
    return Produit(
      id: doc.id,
      libelle: data['libelle'] ?? '',
      description: data['description'] ?? '',
      prix: (data['prix'] ?? 0).toDouble(),
      photoUrl: data['photoUrl'],
    );
  }
}
