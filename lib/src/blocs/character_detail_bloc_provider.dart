import 'package:flutter/material.dart';
import 'character_detail_bloc.dart';
export 'character_detail_bloc.dart';

class CharacterDetailBlocProvider extends InheritedWidget {
  final CharacterDetailBloc bloc;

  CharacterDetailBlocProvider({Key? key, required Widget child})
      : bloc = CharacterDetailBloc(),
        super(key: key, child: child);

  @override
  bool updateShouldNotify(_) {
    return true;
  }

  static CharacterDetailBloc of(BuildContext context) {
    return (context.dependOnInheritedWidgetOfExactType<
            CharacterDetailBlocProvider>() as CharacterDetailBlocProvider)
        .bloc;
  }
}
