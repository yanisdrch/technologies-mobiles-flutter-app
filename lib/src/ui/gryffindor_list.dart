import 'package:flutter/material.dart';
import '../models/character_model.dart';
import '../blocs/character_list_bloc.dart';
import 'character_detail.dart';
import '../blocs/character_detail_bloc_provider.dart';

class GryffindorList extends StatefulWidget {
  @override
  State<StatefulWidget> createState() {
    return GryffindorListState();
  }
}

class GryffindorListState extends State<GryffindorList> {
  @override
  void initState() {
    super.initState();
    bloc.fetchAllCharacters();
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
        title: Text('Gryffindor Characters',
            style: Theme.of(context).textTheme.bodyLarge),
      ),
      body: StreamBuilder(
        stream: bloc.allCharacters,
        builder: (context, AsyncSnapshot<List<CharacterModel>> snapshot) {
          if (snapshot.hasData) {
            // Filtrer uniquement les personnages de Gryffondor
            final gryffindorCharacters = snapshot.data!
                .where((character) =>
                    character.house.toLowerCase() == 'gryffindor')
                .toList();
            return buildList(AsyncSnapshot.withData(
                snapshot.connectionState, gryffindorCharacters));
          } else if (snapshot.hasError) {
            return Text(snapshot.error.toString());
          }
          return Center(child: CircularProgressIndicator());
        },
      ),
    );
  }

  Widget buildList(AsyncSnapshot<List<CharacterModel>> snapshot) {
    return ListView.builder(
      itemCount: snapshot.data!.length,
      itemBuilder: (BuildContext context, int index) {
        Color backgroundColor = index % 2 == 0
            ? Theme.of(context).colorScheme.secondary
            : Theme.of(context).primaryColor;
        return Container(
          color: backgroundColor,
          child: ListTile(
            leading: CircleAvatar(
              backgroundImage: snapshot.data![index].image.isEmpty
                  ? AssetImage('assets/images/placeholder.png')
                  : NetworkImage(snapshot.data![index].image) as ImageProvider,
            ),
            title: Text(
              snapshot.data![index].name,
              style: Theme.of(context).textTheme.bodyLarge,
            ),
            subtitle: Text(
              snapshot.data![index].house,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            onTap: () => openDetailPage(snapshot.data![index]),
          ),
        );
      },
    );
  }

  openDetailPage(CharacterModel character) {
    final page = CharacterDetailBlocProvider(
      child: CharacterDetail(
        name: character.name,
        imageUrl: character.image,
        house: character.house,
        dateOfBirth: character.dateOfBirth,
        actor: character.actor,
        characterId: character.id,
      ),
    );
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) {
        return page;
      }),
    );
  }
}
