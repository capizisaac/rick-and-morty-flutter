import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:flutter_application_1/models/caracter.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class ApiService {
  static const String _baseUrl = 'https://rickandmortyapi.com/api/character';
  static const String _favoritesKey = 'favorite_characters';

  final http.Client _client;

  // Inyección opcional de cliente HTTP para facilitar tests unitarios
  ApiService({http.Client? client}) : _client = client ?? http.Client();

  Future<List<Character>> fetchCharacters({
    String query = '',
    String status = '',
    String species = '',
  }) async {
    final queryParams = <String, String>{};
    if (query.trim().isNotEmpty) queryParams['name'] = query.trim();
    if (status.isNotEmpty) queryParams['status'] = status;
    if (species.trim().isNotEmpty) queryParams['species'] = species.trim();

    final uri = queryParams.isEmpty
        ? Uri.parse(_baseUrl)
        : Uri.parse(_baseUrl).replace(queryParameters: queryParams);

    try {
      final response = await _client
          .get(uri)
          .timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = json.decode(response.body);
        final List<dynamic> results = data['results'] ?? [];
        return results.map((json) => Character.fromJson(json)).toList();
      } else if (response.statusCode == 404) {
        return [];
      } else {
        throw HttpException(
          'Error del servidor al obtener personajes (Código: ${response.statusCode})',
        );
      }
    } on SocketException {
      throw Exception('Sin conexión a internet. Verifica tu red.');
    } on TimeoutException {
      throw Exception('La solicitud tardó demasiado. Intenta nuevamente.');
    } on FormatException {
      throw Exception('Respuesta inválida recibida desde el servidor.');
    } catch (e) {
      throw Exception('Error inesperado al cargar personajes: $e');
    }
  }

  Future<List<int>> getFavoriteIds() async {
    final prefs = await SharedPreferences.getInstance();
    final List<String> storedIds = prefs.getStringList(_favoritesKey) ?? [];
    return storedIds.map((id) => int.parse(id)).toList();
  }

  Future<bool> toggleFavorite(int characterId) async {
    final prefs = await SharedPreferences.getInstance();
    final List<String> storedIds = prefs.getStringList(_favoritesKey) ?? [];
    final String idStr = characterId.toString();

    final bool isNowFavorite;
    if (storedIds.contains(idStr)) {
      storedIds.remove(idStr);
      isNowFavorite = false;
    } else {
      storedIds.add(idStr);
      isNowFavorite = true;
    }

    await prefs.setStringList(_favoritesKey, storedIds);
    return isNowFavorite;
  }
}