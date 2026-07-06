import 'package:flutter/material.dart';
import '../models/pokemon.dart';
import '../pages/pokemon_detail_page.dart';

class PokemonCard extends StatelessWidget {
  const PokemonCard({super.key, required this.pokemon});

  final Pokemon pokemon;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => PokemonDetailPage(pokemon: pokemon),
            ),
          );
        },
        leading: Image.network(pokemon.imageUrl, width: 160, height: 160),
        title: Text(pokemon.name),
        subtitle: Text('#${pokemon.number} - ${pokemon.type}'),
        trailing: const Icon(Icons.arrow_forward_ios),
      ),
    );
  }
}
