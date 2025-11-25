import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/amiibo_model.dart';

class ApiService {
  static const String baseUrl = 'https://www.amiiboapi.com/api/amiibo';

  Future<List<Amiibo>> fetchAllAmiibo() async {
    final response = await http.get(Uri.parse(baseUrl));

    if (response.statusCode == 200) {
      final Map<String, dynamic> body = jsonDecode(response.body);
      final List data = body['amiibo'] ?? [];
      return data.map((e) => Amiibo.fromJson(e)).toList();
    } else {
      throw Exception('Failed to load amiibo');
    }
  }
}
