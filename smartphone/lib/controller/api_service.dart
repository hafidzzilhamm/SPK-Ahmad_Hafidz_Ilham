import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:smartphone/model/smartphone_model.dart';

class ApiService {
  static const String _apiUrl = "http://127.0.0.1:8000/api";

  final String baseUrl = "$_apiUrl/smartphones";

  Future<List<Smartphone>> getSmartphones() async {
    final response = await http.get(Uri.parse(baseUrl));
    if (response.statusCode == 200) {
      List data = json.decode(response.body);
      return data.map((item) => Smartphone.fromJson(item)).toList();
    } else {
      throw Exception(_errorMessage("Failed to load data", response));
    }
  }

  Future<void> addSmartphone(Smartphone smartphone) async {
    final response = await http.post(
      Uri.parse(baseUrl),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode(smartphone.toJson()),
    );

    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw Exception(_errorMessage("Failed to add data", response));
    }
  }

  Future<void> updateSmartphone(Smartphone smartphone) async {
    if (smartphone.id == null) {
      throw Exception("ID smartphone tidak ditemukan");
    }

    final response = await http.put(
      Uri.parse("$baseUrl/${smartphone.id}"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode(smartphone.toJson()),
    );

    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw Exception(_errorMessage("Failed to update data", response));
    }
  }

  Future<void> deleteSmartphone(int id) async {
    final response = await http.delete(Uri.parse("$baseUrl/$id"));

    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw Exception(_errorMessage("Failed to delete data", response));
    }
  }

  String _errorMessage(String message, http.Response response) {
    return "$message (${response.statusCode}): ${response.body}";
  }

  Future<List<dynamic>> prosesVikor() async {
    return _postProcess("$_apiUrl/vikor/hitung", "VIKOR");
  }

  Future<List<dynamic>> prosesWP() async {
    return _postProcess("$_apiUrl/wp/hitung", "WP");
  }

  Future<Map<String, dynamic>> getPerbandingan() async {
    final response = await http.get(
      Uri.parse("$_apiUrl/perbandingan"),
      headers: {"Accept": "application/json"},
    );

    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw Exception(_errorMessage("Gagal memuat uji validasi", response));
    }

    final decoded = json.decode(response.body);
    if (decoded is Map<String, dynamic>) return decoded;

    throw Exception("Format hasil uji validasi tidak dikenali");
  }

  Future<List<dynamic>> getVikorRanking() async {
    return _getList("$_apiUrl/vikor/ranking", "ranking VIKOR");
  }

  Future<List<dynamic>> getWpRanking() async {
    return _getList("$_apiUrl/wp/ranking", "ranking WP");
  }

  Future<List<dynamic>> _getList(String url, String label) async {
    final response = await http.get(
      Uri.parse(url),
      headers: {"Accept": "application/json"},
    );

    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw Exception(_errorMessage("Gagal memuat $label", response));
    }

    final decoded = json.decode(response.body);
    if (decoded is List) return decoded;

    if (decoded is Map<String, dynamic>) {
      final data = decoded['data'] ?? decoded['hasil'];
      if (data is List) return data;
    }

    throw Exception("Format $label tidak dikenali: ${response.body}");
  }

  Future<List<dynamic>> _postProcess(String url, String metode) async {
    final response = await http.post(
      Uri.parse(url),
      headers: {"Accept": "application/json"},
    );

    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw Exception(_errorMessage("Gagal memproses $metode", response));
    }

    final decoded = json.decode(response.body);
    if (decoded is List) return decoded;

    if (decoded is Map<String, dynamic>) {
      final data = decoded['data'] ?? decoded['hasil'];
      if (data is List) return data;
    }

    throw Exception("Format hasil $metode tidak dikenali: ${response.body}");
  }
}
