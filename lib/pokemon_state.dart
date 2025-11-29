import 'package:state_management/pokemon_model.dart';

sealed class PokemonState {}

class EmptyPokemonState implements PokemonState {}

class LoadingPokemonState implements PokemonState {}

class ErrorPokemonState implements PokemonState {
  final String message;

  // construtor
  ErrorPokemonState(this.message);
}

class GettedPokemonState implements PokemonState {
  final List<Pokemon> pokemons;

  // construtor
  GettedPokemonState(this.pokemons);
}
