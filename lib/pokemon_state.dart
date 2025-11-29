import 'package:state_management/pokemon_model.dart';

class PokemonState {
  final bool isLoading;
  final String error;
  final List<Pokemon> pokemons;

  PokemonState({
    required this.isLoading,
    required this.error,
    required this.pokemons,
  });

  factory PokemonState.empty() {
    return PokemonState(isLoading: false, error: '', pokemons: []);
  }

  PokemonState copyWith({
    bool? isLoading,
    String? error,
    List<Pokemon>? pokemons,
  }) {
    return PokemonState(
      isLoading: isLoading ?? this.isLoading,
      error: error ?? this.error,
      pokemons: pokemons ?? this.pokemons,
    );
  }
}
