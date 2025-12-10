import 'dart:convert';
import 'package:http/http.dart' as http;
import '../model/pharmacie.dart';

class PharmacieService {
  static const String url =
      'https://api.jsonbin.io/v3/b/658212f71f5677401f10889b';

  Future<List<Pharmacie>> fetchPharmacies() async {
    final response = await http.get(Uri.parse(url));
    if (response.statusCode == 200) {
      final Map<String, dynamic> jsonBody = json.decode(response.body);
      final List<dynamic> list =
      jsonBody['record']['pharmacies'] as List<dynamic>;
      return list
          .map((e) => Pharmacie.fromJson(e['fields'] as Map<String, dynamic>))
          .toList();
    } else {
      throw Exception('Erreur chargement pharmacies (${response.statusCode})');
    }
  }
}
