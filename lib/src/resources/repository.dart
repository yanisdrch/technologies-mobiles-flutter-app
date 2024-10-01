import 'dart:async';
import 'character_api_provider.dart';
import '../models/character_model.dart';

class Repository {
  final characterApiProvider = CharacterApiProvider();

  Future<List<CharacterModel>> fetchAllCharacters() => characterApiProvider.fetchCharacterList();

  Future<CharacterModel> fetchCharacterById(String id) async {
    List<CharacterModel> characters = await fetchAllCharacters();
    return characters.firstWhere((character) => character.id == id);
  }
}