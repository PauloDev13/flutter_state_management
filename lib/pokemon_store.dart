import 'package:flutter/cupertino.dart';
import 'package:state_management/pokemon_model.dart';
import 'package:state_management/pokemon_service.dart';

class PokemonStore extends ChangeNotifier {
  final service = PokemonService();

  var isLoading = false;
  var error = '';
  var pokemons = <Pokemon>[];

  getPokemons() async {
    isLoading = true;
    error = '';
    notifyListeners();

    try {
      final pokemons = await service.fetchAll();
      this.pokemons = pokemons;
      isLoading = false;
      notifyListeners();
    } catch (e) {
      error = e.toString();
      notifyListeners();
    }
  }
}
