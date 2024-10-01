import 'dart:async';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' show Client;
import '../models/character_model.dart';

class CharacterApiProvider {
  Client client = Client();
  final _baseUrl = "https://hp-api.onrender.com/api/characters";

  Future<List<CharacterModel>> fetchCharacterList() async {
    debugPrint('Fetching character list');
    final response = await client.get(Uri.parse(_baseUrl));
    debugPrint('Response received with status code: ${response.statusCode}');

    if (response.statusCode == 200) {
      debugPrint('Parsing JSON response');
      List<dynamic> jsonResponse = json.decode(response.body);
      debugPrint('JSON parsed, creating CharacterModel list');
      return jsonResponse
          .map((character) => CharacterModel.fromJson(character))
          .toList();
    } else {
      debugPrint('Failed to load characters: ${response.statusCode}');
      throw Exception('Failed to load characters');
    }
  }
}
