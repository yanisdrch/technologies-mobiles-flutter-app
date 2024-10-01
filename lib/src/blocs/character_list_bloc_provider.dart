import 'package:flutter/material.dart';
import 'character_list_bloc.dart';
export 'character_list_bloc.dart';

class CharacterListBlocProvider extends InheritedWidget {
  final CharacterListBloc bloc;

  CharacterListBlocProvider({Key? key, required Widget child})
      : bloc = CharacterListBloc(),
        super(key: key, child: child);

  @override
  bool updateShouldNotify(_) {
    return true;
  }

  static CharacterListBloc of(BuildContext context) {
    return (context.dependOnInheritedWidgetOfExactType<CharacterListBlocProvider>()
            as CharacterListBlocProvider)
        .bloc;
  }
}