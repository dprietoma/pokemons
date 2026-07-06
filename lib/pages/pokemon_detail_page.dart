import 'package:flutter/material.dart';
import '../models/pokemon.dart';

class PokemonDetailPage extends StatelessWidget {
  const PokemonDetailPage({super.key, required this.pokemon});

  final Pokemon pokemon;

  Color _getPokemonTypeColor(String type) {
  final normalizedType = type.toLowerCase();

  if (normalizedType.contains('grass')) {
    return Colors.green;
  }

  if (normalizedType.contains('fire')) {
    return Colors.deepOrange;
  }

  if (normalizedType.contains('water')) {
    return Colors.blue;
  }

  if (normalizedType.contains('electric')) {
    return Colors.amber;
  }

  if (normalizedType.contains('psychic')) {
    return Colors.purple;
  }

  if (normalizedType.contains('fairy')) {
    return Colors.pinkAccent;
  }

  if (normalizedType.contains('normal')) {
    return Colors.brown;
  }

  return Colors.red;
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(pokemon.name),
        backgroundColor: _getPokemonTypeColor(pokemon.type),
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.network(pokemon.imageUrl, width: 160, height: 160),
            const SizedBox(height: 16),
            Text(
              pokemon.name,
              style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text('#${pokemon.number}', style: const TextStyle(fontSize: 20)),
            const SizedBox(height: 8),
            Text('Tipo: ${pokemon.type}', style: const TextStyle(fontSize: 20)),
          ],
        ),
      ),
    );
  }
}
