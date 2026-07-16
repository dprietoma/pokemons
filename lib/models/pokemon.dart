class Pokemon {
  final String name;
  final String number;
  final String type;
  final String imageUrl;
  final String description;
  final String category;
  final String ability;
  final String height;
  final String weight;
  final String habitat;

  const Pokemon({
    required this.name,
    required this.number,
    required this.type,
    required this.imageUrl,
    required this.description,
    required this.category,
    required this.ability,
    required this.height,
    required this.weight,
    required this.habitat,
  });

  factory Pokemon.fromApi({
    required Map<String, dynamic> pokemonJson,
    required Map<String, dynamic> speciesJson,
  }) {
    final id = pokemonJson['id'] as int;

    final types = (pokemonJson['types'] as List)
        .map((typeInfo) => typeInfo['type']['name'] as String)
        .map(_capitalize)
        .join(' / ');

    final abilities = (pokemonJson['abilities'] as List)
        .map((abilityInfo) => abilityInfo['ability']['name'] as String)
        .map((abilityName) => abilityName.replaceAll('-', ' '))
        .map(_capitalize)
        .join(', ');

    final description = _getSpanishDescription(speciesJson);
    final category = _getSpanishCategory(speciesJson);
    final habitat = _getHabitat(speciesJson);

    return Pokemon(
      name: _capitalize(pokemonJson['name'] as String),
      number: id.toString().padLeft(3, '0'),
      type: types,
      imageUrl:
          'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/official-artwork/$id.png',
      description: description,
      category: category,
      ability: abilities,
      height: '${((pokemonJson['height'] as int) / 10).toStringAsFixed(1)} m',
      weight: '${((pokemonJson['weight'] as int) / 10).toStringAsFixed(1)} kg',
      habitat: habitat,
    );
  }
}

String _capitalize(String value) {
  if (value.isEmpty) return value;

  return value[0].toUpperCase() + value.substring(1);
}

String _getSpanishDescription(Map<String, dynamic> speciesJson) {
  final entries = speciesJson['flavor_text_entries'] as List;

  final spanishEntry = entries.cast<Map<String, dynamic>>().firstWhere(
        (entry) => entry['language']['name'] == 'es',
        orElse: () => entries.cast<Map<String, dynamic>>().first,
      );

  final flavorText = spanishEntry['flavor_text'] as String;

  return flavorText
      .replaceAll('\n', ' ')
      .replaceAll('\f', ' ')
      .replaceAll('  ', ' ');
}

String _getSpanishCategory(Map<String, dynamic> speciesJson) {
  final genera = speciesJson['genera'] as List;

  final spanishGenus = genera.cast<Map<String, dynamic>>().firstWhere(
        (genus) => genus['language']['name'] == 'es',
        orElse: () => genera.cast<Map<String, dynamic>>().first,
      );

  return spanishGenus['genus'] as String;
}

String _getHabitat(Map<String, dynamic> speciesJson) {
  final habitat = speciesJson['habitat'];

  if (habitat == null) {
    return 'Desconocido';
  }

  final habitatName = habitat['name'] as String;

  return _capitalize(habitatName.replaceAll('-', ' '));
}