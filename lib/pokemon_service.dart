import 'package:state_management/pokemon_model.dart';

class PokemonService {
  Future<List<Pokemon>> fetchAll() async {
    await Future.delayed(const Duration(seconds: 2));
    return [
      Pokemon('Pikachu'),
      Pokemon('Mewtwo'),
      Pokemon('Mew'),
      Pokemon('Rayquaza'),
      Pokemon('Lugia'),
      Pokemon('Giratina'),
      Pokemon('Kyurem'),
      Pokemon('Eternatus'),
    ];
  }
}
