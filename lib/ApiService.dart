import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:stage/Complexe.dart';
import 'package:stage/annonce.dart';

class Apiservice {
  static const String baseUrl = "http://localhost:1337/api";
  
  Future<List<Complexe>> fetchComplexes() async {
    try {
      final response = await http.get(Uri.parse("$baseUrl/complexes"));
      
      if(response.statusCode == 200){
        final Map<String, dynamic> responseData = jsonDecode(response.body);
        final List<dynamic> jsonList = responseData['data'] ?? [];
        
        return jsonList.map((json) => Complexe.fromJson(json)).toList();
      } else {
        throw Exception("Erreur HTTP ${response.statusCode}");
      }
    } catch (e) {
      print("Erreur fetchComplexes: $e");
      rethrow;
    }
  }

  Future<List<Annonce>> fetchAnnonces() async {
    try {
      final response = await http.get(Uri.parse("$baseUrl/announcements"));
      
      if (response.statusCode == 200) {
        final Map<String, dynamic> responseData = jsonDecode(response.body);
        final List<dynamic> jsonList = responseData['data'] ?? [];
        
        return jsonList.map((json) => Annonce.fromJson(json)).toList();
      } else {
        throw Exception("Erreur HTTP ${response.statusCode}");
      }
    } catch (e) {
      print("Erreur fetchAnnonces: $e");
      rethrow;
    }
  }
}