import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/pokemon.dart';

class PokemonService {
  static const String _baseUrl = 'https://pokeapi.co/api/v2';

  Future<List<Pokemon>> getPokemons({int limit = 25}) async {
    final requests = List.generate(
      limit,
      (index) => getPokemonById(index + 1),
    );

    return Future.wait(requests);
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