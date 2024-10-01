import 'wand_model.dart';

class CharacterModel {
  String _id;
  String _name;
  String _species;
  String _gender;
  String _house;
  String _dateOfBirth;
  String _yearOfBirth;
  String _ancestry;
  String _eyeColour;
  String _hairColour;
  Wand _wand;
  String _patronus;
  bool _hogwartsStudent;
  bool _hogwartsStaff;
  String _actor;
  bool _alive;
  String _image;

  CharacterModel({
    required String id,
    required String name,
    required String species,
    required String gender,
    required String house,
    required String dateOfBirth,
    required String yearOfBirth,
    required String ancestry,
    required String eyeColour,
    required String hairColour,
    required Wand wand,
    required String patronus,
    required bool hogwartsStudent,
    required bool hogwartsStaff,
    required String actor,
    required bool alive,
    required String image,
  })  : _id = id,
        _name = name,
        _species = species,
        _gender = gender,
        _house = house,
        _dateOfBirth = dateOfBirth,
        _yearOfBirth = yearOfBirth,
        _ancestry = ancestry,
        _eyeColour = eyeColour,
        _hairColour = hairColour,
        _wand = wand,
        _patronus = patronus,
        _hogwartsStudent = hogwartsStudent,
        _hogwartsStaff = hogwartsStaff,
        _actor = actor,
        _alive = alive,
        _image = image;

  factory CharacterModel.fromJson(Map<String, dynamic> json) {
    return CharacterModel(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      species: json['species'] ?? '',
      gender: json['gender'] ?? '',
      house: json['house'] ?? '',
      dateOfBirth: json['dateOfBirth'] ?? '',
      yearOfBirth: json['yearOfBirth']?.toString() ?? '',
      ancestry: json['ancestry'] ?? '',
      eyeColour: json['eyeColour'] ?? '',
      hairColour: json['hairColour'] ?? '',
      wand: json['wand'] != null ? Wand.fromJson(json['wand']) : Wand.empty(),
      patronus: json['patronus'] ?? '',
      hogwartsStudent: json['hogwartsStudent'] ?? false,
      hogwartsStaff: json['hogwartsStaff'] ?? false,
      actor: json['actor'] ?? '',
      alive: json['alive'] ?? true,
      image: json['image'] ?? '',
    );
  }

  String get id => _id;
  String get name => _name;
  String get species => _species;
  String get gender => _gender;
  String get house => _house;
  String get dateOfBirth => _dateOfBirth;
  String get yearOfBirth => _yearOfBirth;
  String get ancestry => _ancestry;
  String get eyeColour => _eyeColour;
  String get hairColour => _hairColour;
  Wand get wand => _wand;
  String get patronus => _patronus;
  bool get hogwartsStudent => _hogwartsStudent;
  bool get hogwartsStaff => _hogwartsStaff;
  String get actor => _actor;
  bool get alive => _alive;
  String get image => _image;
}
