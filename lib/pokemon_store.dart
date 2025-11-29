import 'package:flutter/cupertino.dart';
import 'package:state_management/pokemon_service.dart';
import 'package:state_management/pokemon_state.dart';

class PokemonStore extends ChangeNotifier {
  final service = PokemonService();
  var state = PokemonState.empty();

  getPokemons() async {
    state = state.copyWith(error: '', isLoading: true);
    notifyListeners();

    try {
      final pokemons = await service.fetchAll();
      state = state.copyWith(isLoading: false, pokemons: pokemons);
      notifyListeners();
    } catch (e) {
      state = state.copyWith(error: e.toString());
      notifyListeners();
    }
  }
}
