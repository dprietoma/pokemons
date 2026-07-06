import 'package:flutter/material.dart';
import '../models/pokemon.dart';
import '../widgets/pokemon_card.dart';

class PokemonHomePage extends StatelessWidget {
  const PokemonHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final pokemons = const [
      Pokemon(
        name: 'Bulbasaur',
        number: '001',
        type: 'Grass',
        imageUrl: 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/official-artwork/1.png',
      ),
      Pokemon(
        name: 'Charmander',
        number: '004',
        type: 'Fire',
        imageUrl: 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/official-artwork/4.png',
      ),
      Pokemon(
        name: 'Squirtle',
        number: '007',
        type: 'Water',
        imageUrl: 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/official-artwork/7.png',
      ),
      Pokemon(
        name: 'Pikachu',
        number: '025',
        type: 'Electric',
        imageUrl: 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/official-artwork/25.png',
      ),
      Pokemon(
        name: 'Jigglypuff',
        number: '039',
        type: 'Normal / Fairy',
        imageUrl: 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/official-artwork/39.png',
      ),
      Pokemon(
        name: 'Mewtwo',
        number: '150',
        type: 'Psychic',
        imageUrl: 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/official-artwork/150.png',
      ),
    ];

 
 

  


    return Scaffold(
      appBar: AppBar(
        title: const Text('Pokédex'),
        centerTitle: true,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: pokemons.length,
        itemBuilder: (context, index) {
          final pokemon = pokemons[index];

          return PokemonCard(pokemon: pokemon);
        },
      ),
    );
  }
}