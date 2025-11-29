import 'package:flutter/cupertino.dart';
import 'package:state_management/pokemon_service.dart';
import 'package:state_management/pokemon_state.dart';

class PokemonStore extends ChangeNotifier {
  final service = PokemonService();
  PokemonState state = EmptyPokemonState();

  getPokemons() async {
    state = LoadingPokemonState();
    notifyListeners();

    try {
      final pokemons = await service.fetchAll();
      state = GettedPokemonState(pokemons);
      notifyListeners();
    } catch (e) {
      state = ErrorPokemonState(e.toString());
      notifyListeners();
    }
  }
}
