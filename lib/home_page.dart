import 'package:flutter/material.dart';
import 'package:state_management/pokemon_store.dart';

class HomePageState extends StatefulWidget {
  const HomePageState({super.key});

  @override
  State<HomePageState> createState() => _HomePageStateState();
}

class _HomePageStateState extends State<HomePageState> {
  final store = PokemonStore();

  @override
  void initState() {
    super.initState();
    store.addListener(() {
      setState(() {});
    });
  }

  @override
  Widget build(BuildContext context) {
    Widget body = Container();
    if (store.isLoading) {
      body = const Center(child: CircularProgressIndicator());
    } else if (store.error.isNotEmpty) {
      body = Center(
        child: ElevatedButton(
          onPressed: store.getPokemons,
          child: Text(store.error),
        ),
      );
    } else if (store.pokemons.isEmpty) {
      body = Center(
        child: ElevatedButton(
          onPressed: store.getPokemons,
          child: const Text('Toque aqui'),
        ),
      );
    } else {
      body = ListView.builder(
        itemCount: store.pokemons.length,
        itemBuilder: (context, index) {
          final pokemon = store.pokemons[index];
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
  }
}
