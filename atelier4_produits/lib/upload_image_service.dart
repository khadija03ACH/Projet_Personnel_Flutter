import 'dart:io';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:path/path.dart' as p;

class UploadImageService {
  final FirebaseStorage storage = FirebaseStorage.instance;

  Future<String> uploadProduitImage(File file, String produitId) async {
    final ext = p.extension(file.path);
    final ref = storage.ref().child('produits/$produitId$ext');
    final task = await ref.putFile(file);
    final url = await task.ref.getDownloadURL();
    return url;
  }
}
