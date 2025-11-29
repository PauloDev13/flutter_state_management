import 'package:flutter/material.dart';
import 'package:state_management/pokemon_store.dart';

class HomePageState extends StatelessWidget {
  HomePageState({super.key});
  final store = PokemonStore();

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: store,
      builder: (context, child) {
        Widget body = Container();
        final state = store.state;

        if (state.isLoading) {
          body = const Center(child: CircularProgressIndicator());
        } else if (state.error.isNotEmpty) {
          body = Center(
            child: ElevatedButton(
              onPressed: store.getPokemons,
              child: Text(state.error),
            ),
          );
        } else if (state.pokemons.isEmpty) {
          body = Center(
            child: ElevatedButton(
              onPressed: store.getPokemons,
              child: const Text('Toque aqui'),
            ),
          );
        } else {
          body = ListView.builder(
            itemCount: state.pokemons.length,
            itemBuilder: (context, index) {
              final pokemon = state.pokemons[index];
              return ListTile(title: Text(pokemon.name));
            },
          );
        }
        return MaterialApp(
          home: Scaffold(
            appBar: AppBar(title: Text('Lista de Pokemon')),
            body: body,
          ),
        );
      },
    );
  }
}
