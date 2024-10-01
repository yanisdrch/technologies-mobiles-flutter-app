import 'dart:async';
import 'package:rxdart/rxdart.dart';
import '../models/character_model.dart';
import '../resources/repository.dart';

class CharacterDetailBloc {
  final _repository = Repository();
  final _characterId = PublishSubject<String>();
  final _character = BehaviorSubject<Future<CharacterModel>>();

  Function(String) get fetchCharacterById => _characterId.sink.add;
  Stream<Future<CharacterModel>> get character => _character.stream;

  CharacterDetailBloc() {
    _characterId.stream.transform(_itemTransformer()).pipe(_character);
  }

  dispose() async {
    _characterId.close();
    await _character.drain();
    _character.close();
  }

  _itemTransformer() {
    return StreamTransformer<String, Future<CharacterModel>>.fromHandlers(
      handleData: (String id, EventSink<Future<CharacterModel>> sink) {
        sink.add(_repository.fetchCharacterById(id));
      },
    );
  }
}
