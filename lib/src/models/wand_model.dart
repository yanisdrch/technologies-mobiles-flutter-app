class Wand {
  String _wood;
  String _core;
  String _length;

  Wand({
    required String wood,
    required String core,
    required String length,
  })  : _wood = wood,
        _core = core,
        _length = length;

  factory Wand.fromJson(Map<String, dynamic> json) {
    return Wand(
      wood: json['wood'] ?? '',
      core: json['core'] ?? '',
      length: json['length']?.toString() ?? '',
    );
  }

  factory Wand.empty() {
    return Wand(wood: '', core: '', length: '');
  }

  String get wood => _wood;
  String get core => _core;
  String get length => _length;
}
