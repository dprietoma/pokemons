import 'package:flutter/material.dart';
import '../models/pokemon.dart';
import '../pages/pokemon_detail_page.dart';

class PokemonCard extends StatelessWidget {
  const PokemonCard({
    super.key,
    required this.pokemon,
    required this.isFavorite,
    required this.onFavoriteTap,
  });

  final Pokemon pokemon;
  final bool isFavorite;
  final VoidCallback onFavoriteTap;

  Color _getPokemonTypeColor(String type) {
    final normalizedType = type.toLowerCase();

    if (normalizedType.contains('grass') || normalizedType.contains('planta')) {
      return Colors.green;
    }

    if (normalizedType.contains('fire') || normalizedType.contains('fuego')) {
      return Colors.deepOrange;
    }

    if (normalizedType.contains('water') || normalizedType.contains('agua')) {
      return Colors.blue;
    }

    if (normalizedType.contains('electric') ||
        normalizedType.contains('eléctrico')) {
      return Colors.amber;
    }

    if (normalizedType.contains('bug') || normalizedType.contains('bicho')) {
      return Colors.lightGreen;
    }

    if (normalizedType.contains('poison') ||
        normalizedType.contains('veneno')) {
      return Colors.purple;
    }

    if (normalizedType.contains('psychic') ||
        normalizedType.contains('psíquico')) {
      return Colors.deepPurple;
    }

    if (normalizedType.contains('fairy') || normalizedType.contains('hada')) {
      return Colors.pinkAccent;
    }

    if (normalizedType.contains('normal')) {
      return Colors.brown;
    }

    return Colors.red;
  }

  @override
  Widget build(BuildContext context) {
    final typeColor = _getPokemonTypeColor(pokemon.type);

    return InkWell(
      borderRadius: BorderRadius.circular(20),
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => PokemonDetailPage(pokemon: pokemon),
          ),
        );
      },
      child: Card(
        margin: EdgeInsets.zero,
        color: typeColor.withValues(alpha: 0.18),
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    '#${pokemon.number}',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: typeColor,
                    ),
                  ),
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.85),
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.black87, width: 1.2),
                    ),
                    child: IconButton(
                      onPressed: onFavoriteTap,
                      icon: Icon(
                        isFavorite ? Icons.favorite : Icons.favorite_border,
                        color: isFavorite ? Colors.red : Colors.black87,
                      ),
                      iconSize: 22,
                      padding: const EdgeInsets.all(6),
                      constraints: const BoxConstraints(),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 4),
              Image.network(
                pokemon.imageUrl,
                width: 90,
                height: 90,
                fit: BoxFit.contain,
              ),
              const SizedBox(height: 4),
              Text(
                pokemon.name,
                textAlign: TextAlign.center,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  color: typeColor,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  pokemon.type,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
