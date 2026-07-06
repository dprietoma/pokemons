import 'package:flutter/material.dart';
import 'package:pokemons/theme/app_theme.dart';
import 'pages/pokemon_home_page.dart';

void main() {
  runApp(const PokemonApp());
}

class PokemonApp extends StatelessWidget {
  const PokemonApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Pokédex',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: const PokemonHomePage(),
    );
  }
}
