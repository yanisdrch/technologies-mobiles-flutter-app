import 'package:flutter/material.dart';
import '../models/character_model.dart';
import '../blocs/character_list_bloc.dart';
import 'character_detail.dart';
import '../blocs/character_detail_bloc_provider.dart';

class CharacterList extends StatefulWidget {
  @override
  State<StatefulWidget> createState() {
    return CharacterListState();
  }
}

class CharacterListState extends State<CharacterList> {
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
        title: Text('Harry Potter Characters'),
      ),
      body: StreamBuilder(
        stream: bloc.allCharacters,
        builder: (context, AsyncSnapshot<List<CharacterModel>> snapshot) {
          if (snapshot.hasData) {
            return buildList(snapshot);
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
        return ListTile(
          leading: CircleAvatar(
            backgroundImage: NetworkImage(snapshot.data![index].image),
          ),
          title: Text(snapshot.data![index].name),
          subtitle: Text(snapshot.data![index].house),
          onTap: () => openDetailPage(snapshot.data![index]),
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
