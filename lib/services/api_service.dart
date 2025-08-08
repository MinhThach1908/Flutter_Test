import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/place_model.dart';

class ApiService {
  final String apiUrl = "${STRAPI_BASE_URL}/api/places?populate[imageUrl]=true";

  Future<List<Place>> getAllPlace() async {
    try {
      final response = await http.get(Uri.parse(apiUrl));

      if (response.statusCode == 200) {
        final Map<String, dynamic> jsonResponse = json.decode(response.body);
        final List<dynamic> data = jsonResponse['data'];
        
        return data.map((item) => Place.fromJson(item)).toList();
      } else {
        throw Exception('Failed to load places. Status code: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Failed to connect to the server: $e');
    }
  }
}