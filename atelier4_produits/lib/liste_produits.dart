import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'produit.dart';

class ListeProduits extends StatefulWidget {
  const ListeProduits({super.key});

  @override
  State<ListeProduits> createState() => _ListeProduitsState();
}

class _ListeProduitsState extends State<ListeProduits> {
  final CollectionReference<Map<String, dynamic>> produitsRef =
  FirebaseFirestore.instance.collection('produits');

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Produits')),
      body: StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
        stream: produitsRef.snapshots(),
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return const Center(child: Text('Erreur de chargement'));
          }
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final docs = snapshot.data!.docs;
          if (docs.isEmpty) {
            return const Center(child: Text('Aucun produit'));
          }

          final produits = docs
              .map((d) => Produit.fromFirestore(d))
              .toList();

          return ListView.builder(
            itemCount: produits.length,
            itemBuilder: (context, index) {
              final p = produits[index];
              return ListTile(
                leading: (p.photoUrl != null && p.photoUrl!.isNotEmpty)
                    ? Image.network(
                  p.photoUrl!,
                  width: 56,
                  height: 56,
                  fit: BoxFit.cover,
                )
                    : const Icon(Icons.image_not_supported),
                title: Text(p.libelle),
                subtitle: Text(
                  '${p.prix.toStringAsFixed(2)} DH\n${p.description}',
                ),
                isThreeLine: true,
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _ajouterProduitTest,
        child: const Icon(Icons.add),
      ),
    );
  }

  Future<void> _ajouterProduitTest() async {
    await produitsRef.add({
      'libelle': 'Produit test',
      'description': 'Description test',
      'prix': 100,
      'photoUrl': '',
    });
  }
}
