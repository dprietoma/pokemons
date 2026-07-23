import 'package:flutter/material.dart';
import 'package:pokemons/models/pokemon.dart';
import '../services/pokemon_service.dart';
import '../widgets/pokemon_card.dart';
import '../services/favorite_service.dart';

class PokemonHomePage extends StatefulWidget {
  const PokemonHomePage({super.key});

  @override
  State<PokemonHomePage> createState() => _PokemonHomePageState();
}

class _PokemonHomePageState extends State<PokemonHomePage> {
  int selectedIndex = 0;
  String searchQuery = '';

  final List<String> favoritePokemonNumbers = [];
  final PokemonService pokemonService = PokemonService();
  final FavoriteService favoriteService = FavoriteService();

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
    setState(() {
      isLoading = true;
      errorMessage = null;
    });

    try {
      final result = await pokemonService.getPokemons(limit: 150);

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

    await favoriteService.saveFavoritePokemonNumbers(favoritePokemonNumbers);
  }

  Future<void> loadFavorites() async {
    final savedFavorites = await favoriteService.getFavoritePokemonNumbers();

    setState(() {
      favoritePokemonNumbers.clear();
      favoritePokemonNumbers.addAll(savedFavorites);
    });
  }

  @override
  Widget build(BuildContext context) {
    final filteredPokemons = pokemons.where((pokemon) {
      final query = searchQuery.toLowerCase().trim();

      final name = pokemon.name.toLowerCase();
      final number = pokemon.number.toLowerCase();
      final type = pokemon.type.toLowerCase();
      final ability = pokemon.ability.toLowerCase();

      return name.contains(query) ||
          number.contains(query) ||
          type.contains(query) ||
          ability.contains(query);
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
                ? const Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        CircularProgressIndicator(),
                        SizedBox(height: 16),
                        Text(
                          'Cargando Pokédex...',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  )
                : errorMessage != null
                ? Center(
                    child: Padding(
                      padding: const EdgeInsets.all(24),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(
                            Icons.wifi_off,
                            size: 52,
                            color: Colors.red,
                          ),
                          const SizedBox(height: 12),
                          Text(
                            errorMessage!,
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 16),
                          FilledButton.icon(
                            onPressed: loadPokemons,
                            icon: const Icon(Icons.refresh),
                            label: const Text('Reintentar'),
                          ),
                        ],
                      ),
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
