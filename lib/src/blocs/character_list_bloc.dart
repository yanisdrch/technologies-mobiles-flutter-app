import 'package:rxdart/rxdart.dart';
import '../models/character_model.dart';
import '../resources/repository.dart';

class CharacterListBloc {
  final _repository = Repository();
  final _charactersFetcher = PublishSubject<List<CharacterModel>>();

  Stream<List<CharacterModel>> get allCharacters => _charactersFetcher.stream;

  fetchAllCharacters() async {
    List<CharacterModel> characterList = await _repository.fetchAllCharacters();
    _charactersFetcher.sink.add(characterList);
  }

  dispose() {
    _charactersFetcher.close();
  }
}

final bloc = CharacterListBloc();