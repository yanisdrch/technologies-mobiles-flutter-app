import 'package:flutter/material.dart';
import '../blocs/character_detail_bloc_provider.dart';
import '../models/character_model.dart';
import '../models/wand_model.dart';

class CharacterDetail extends StatefulWidget {
  final String name;
  final String imageUrl;
  final String house;
  final String dateOfBirth;
  final String actor;
  final String characterId;

  CharacterDetail({
    required this.name,
    required this.imageUrl,
    required this.house,
    required this.dateOfBirth,
    required this.actor,
    required this.characterId,
  });

  @override
  State<StatefulWidget> createState() {
    return CharacterDetailState(
      name: name,
      imageUrl: imageUrl,
      house: house,
      dateOfBirth: dateOfBirth,
      actor: actor,
      characterId: characterId,
    );
  }
}

class CharacterDetailState extends State<CharacterDetail> {
  final String name;
  final String imageUrl;
  final String house;
  final String dateOfBirth;
  final String actor;
  final String characterId;

  late CharacterDetailBloc bloc;

  CharacterDetailState({
    required this.name,
    required this.imageUrl,
    required this.house,
    required this.dateOfBirth,
    required this.actor,
    required this.characterId,
  });

  @override
  void didChangeDependencies() {
    bloc = CharacterDetailBlocProvider.of(context);
    bloc.fetchCharacterById(characterId);
    super.didChangeDependencies();
  }

  @override
  void dispose() {
    bloc.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).primaryColor,
        title: Text(name, style: Theme.of(context).textTheme.bodyLarge),
      ),
      body: StreamBuilder(
        stream: bloc.character,
        builder: (context, AsyncSnapshot<Future<CharacterModel>> snapshot) {
          if (snapshot.hasData) {
            return FutureBuilder(
              future: snapshot.data,
              builder: (context, AsyncSnapshot<CharacterModel> itemSnapshot) {
                if (itemSnapshot.hasData) {
                  return buildCharacterDetail(itemSnapshot.data!);
                } else {
                  return Center(child: CircularProgressIndicator());
                }
              },
            );
          } else {
            return Center(child: CircularProgressIndicator());
          }
        },
      ),
    );
  }

  Widget buildCharacterDetail(CharacterModel character) {
    return Container(
      color: Theme.of(context).primaryColor,
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            if (character.image.isNotEmpty)
                          Center(
              child: Container(
                width: 200,
                height: 300,
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: NetworkImage(character.image),
                    fit: BoxFit.cover,
                  ),
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
            SizedBox(height: 20),
            DetailItem(title: 'Name', value: character.name),
            DetailItem(title: 'House', value: character.house),
            DetailItem(title: 'Date of Birth', value: character.dateOfBirth),
            DetailItem(title: 'Actor', value: character.actor),
            DetailItem(title: 'Species', value: character.species),
            DetailItem(title: 'Gender', value: character.gender),
            DetailItem(title: 'Ancestry', value: character.ancestry),
            DetailItem(title: 'Eye Color', value: character.eyeColour),
            DetailItem(title: 'Hair Color', value: character.hairColour),
            DetailItem(title: 'Patronus', value: character.patronus),
            DetailItem(
                title: 'Hogwarts Student',
                value: character.hogwartsStudent ? 'Yes' : 'No'),
            DetailItem(
                title: 'Hogwarts Staff',
                value: character.hogwartsStaff ? 'Yes' : 'No'),
            DetailItem(title: 'Alive', value: character.alive ? 'Yes' : 'No'),
            WandDetail(wand: character.wand),
            if (character.image.isEmpty)
              SizedBox(height: 92),
          ],
        ),
      ),
    );
  }
}

class DetailItem extends StatelessWidget {
  final String title;
  final String value;

  DetailItem({required this.title, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 120,
            child: Text(
              '$title:',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          Expanded(
            child: Text(value.isNotEmpty ? value : 'Unknown'),
          ),
        ],
      ),
    );
  }
}

class WandDetail extends StatelessWidget {
  final Wand wand;

  WandDetail({required this.wand});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Wand:', style: TextStyle(fontWeight: FontWeight.bold)),
          SizedBox(height: 8),
          DetailItem(title: 'Wood', value: wand.wood),
          DetailItem(title: 'Core', value: wand.core),
          DetailItem(title: 'Length', value: wand.length),
        ],
      ),
    );
  }
}
