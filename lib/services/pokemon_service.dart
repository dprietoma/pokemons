import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/pokemon.dart';

class PokemonService {
  static const String _baseUrl = 'https://pokeapi.co/api/v2';

  Future<List<Pokemon>> getPokemons({int limit = 151}) async {
  final pokemons = <Pokemon>[];
  const batchSize = 20;

  for (int start = 1; start <= limit; start += batchSize) {
    final end = (start + batchSize - 1) > limit
        ? limit
        : start + batchSize - 1;

    final requests = List.generate(
      end - start + 1,
      (index) => getPokemonById(start + index),
    );

    final batchResult = await Future.wait(requests);

    pokemons.addAll(batchResult);
  }

  return pokemons;
}

  Future<Pokemon> getPokemonById(int id) async {
    final pokemonJson = await _getJson('$_baseUrl/pokemon/$id');
    final speciesJson = await _getJson('$_baseUrl/pokemon-species/$id');

    return Pokemon.fromApi(
      pokemonJson: pokemonJson,
      speciesJson: speciesJson,
    );
  }

  Future<Map<String, dynamic>> _getJson(String url) async {
    final uri = Uri.parse(url);

    final response = await http.get(uri).timeout(
          const Duration(seconds: 10),
        );

    if (response.statusCode != 200) {
      throw Exception('Error consultando $url');
    }

    return jsonDecode(response.body) as Map<String, dynamic>;
  }
}