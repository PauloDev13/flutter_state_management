import 'package:flutter/material.dart';
import 'package:state_management/pokemon_model.dart';
import 'package:state_management/pokemon_service.dart';

class HomePageState extends StatefulWidget {
  const HomePageState({super.key});

  @override
  State<HomePageState> createState() => _HomePageStateState();
}

class _HomePageStateState extends State<HomePageState> {
  final service = PokemonService();

  var isLoading = false;
  var error = '';
  var pokemons = <Pokemon>[];

  getPokemons() async {
    setState(() {
      isLoading = true;
      error = '';
    });

    try {
      final pokemons = await service.fetchAll();
      setState(() {
        this.pokemons = pokemons;
        isLoading = false;
      });
    } catch (e) {
      setState(() {
        error = e.toString();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    Widget body = Container();
    if (isLoading) {
      body = const Center(child: CircularProgressIndicator());
    } else if (error.isNotEmpty) {
      body = Center(
        child: ElevatedButton(onPressed: getPokemons, child: Text(error)),
      );
    } else if (pokemons.isEmpty) {
      body = Center(
        child: ElevatedButton(
          onPressed: getPokemons,
          child: const Text('Toque aqui'),
        ),
      );
    } else {
      body = ListView.builder(
        itemCount: pokemons.length,
        itemBuilder: (context, index) {
          final pokemon = pokemons[index];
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
