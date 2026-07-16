import 'package:flutter/material.dart';
import 'package:pokemons/models/pokemon.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../services/pokemon_service.dart';

import '../data/pokemon_data.dart';
import '../widgets/pokemon_card.dart';

class PokemonHomePage extends StatefulWidget {
  const PokemonHomePage({super.key});

  @override
  State<PokemonHomePage> createState() => _PokemonHomePageState();
}

class _PokemonHomePageState extends State<PokemonHomePage> {
  int selectedIndex = 0;
  String searchQuery = '';
  final List<String> favoritePokemonNumbers = [];
  static const String favoritesKey = 'favorite_pokemon_numbers';
  final PokemonService pokemonService = PokemonService();

  List<Pokemon> pokemons = [];
  bool isLoading = true;
  String? errorMessage;

  @override
  void initState() {
    super.initState();
    loadFavorites();
    loadPokemons();
  }

  Future<void> loadPokemons() async {
  try {
    debugPrint('Cargando Pokémon...');

    final result = await pokemonService.getPokemons(limit: 25);

    debugPrint('Pokémon cargados: ${result.length}');

    setState(() {
      pokemons = result;
      isLoading = false;
      errorMessage = null;
    });
  } catch (error) {
    debugPrint('Error cargando Pokémon: $error');

    setState(() {
      isLoading = false;
      errorMessage = 'No se pudieron cargar los Pokémon';
    });
  }
}

  Future<void> toggleFavorite(String pokemonNumber) async {
    setState(() {
      if (favoritePokemonNumbers.contains(pokemonNumber)) {
        favoritePokemonNumbers.remove(pokemonNumber);
      } else {
        favoritePokemonNumbers.add(pokemonNumber);
      }
    });

    final prefs = await SharedPreferences.getInstance();

    await prefs.setStringList(favoritesKey, favoritePokemonNumbers);
  }

  Future<void> loadFavorites() async {
    final prefs = await SharedPreferences.getInstance();

    final savedFavorites = prefs.getStringList(favoritesKey) ?? [];

    setState(() {
      favoritePokemonNumbers.clear();
      favoritePokemonNumbers.addAll(savedFavorites);
    });
  }

  @override
  Widget build(BuildContext context) {
    final filteredPokemons = pokemons.where((pokemon) {
      final pokemonName = pokemon.name.toLowerCase();
      final query = searchQuery.toLowerCase();

      return pokemonName.contains(query);
    }).toList();

    final favoritePokemons = pokemons.where((pokemon) {
      return favoritePokemonNumbers.contains(pokemon.number);
    }).toList();

    final pages = [
      Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              onChanged: (value) {
                setState(() {
                  searchQuery = value;
                });
              },
              decoration: InputDecoration(
                hintText: 'Buscar Pokémon...',
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),
          Expanded(
            child: isLoading
                ? const Center(child: CircularProgressIndicator())
                : errorMessage != null
                ? Center(child: Text(errorMessage!))
                : filteredPokemons.isEmpty
                ? const Center(
                    child: Text(
                      'No encontramos ese Pokémon',
                      style: TextStyle(fontSize: 18),
                    ),
                  )
                : GridView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: filteredPokemons.length,
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: 12,
                          mainAxisSpacing: 12,
                          mainAxisExtent: 230,
                        ),
                    itemBuilder: (context, index) {
                      final pokemon = filteredPokemons[index];

                      return PokemonCard(
                        pokemon: pokemon,
                        isFavorite: favoritePokemonNumbers.contains(
                          pokemon.number,
                        ),
                        onFavoriteTap: () => toggleFavorite(pokemon.number),
                      );
                    },
                  ),
          ),
        ],
      ),
      favoritePokemons.isEmpty
          ? const Center(
              child: Text(
                'Aún no tienes favoritos',
                style: TextStyle(fontSize: 20),
              ),
            )
          : GridView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: favoritePokemons.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                mainAxisExtent: 230,
              ),
              itemBuilder: (context, index) {
                final pokemon = favoritePokemons[index];

                return PokemonCard(
                  pokemon: pokemon,
                  isFavorite: favoritePokemonNumbers.contains(pokemon.number),
                  onFavoriteTap: () => toggleFavorite(pokemon.number),
                );
              },
            ),
      const Center(
        child: Text('Mi equipo Pokémon', style: TextStyle(fontSize: 24)),
      ),
      const Center(
        child: Text('Perfil de entrenador', style: TextStyle(fontSize: 24)),
      ),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Pokédex'), centerTitle: true),
      body: pages[selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedIndex,
        onTap: (index) {
          setState(() {
            selectedIndex = index;
          });
        },
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.list_alt), label: 'Pokédex'),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite_border),
            label: 'Favoritos',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.cases_outlined),
            label: 'Equipo',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            label: 'Perfil',
          ),
        ],
      ),
    );
  }
}
