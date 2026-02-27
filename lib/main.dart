import 'package:flutter/material.dart';

void main() {
  runApp(const PokemonStartApp());
}

class PokemonStartApp extends StatelessWidget {
  const PokemonStartApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(useMaterial3: true),
      home: const PokemonStartScreen(),
    );
  }
}

class PokemonStartScreen extends StatefulWidget {
  const PokemonStartScreen({super.key});

  @override
  State<PokemonStartScreen> createState() => _PokemonStartScreenState();
}

  final starters = [
    Pokemon(name: "Bulbassaur", image: "images/bulbassaur.png"),
    Pokemon(name: "Charmander", image: "images/charmander.png"),
    Pokemon(name: "Squirtle", image: "images/squirtle.png")
  ];

class _PokemonStartScreenState extends State<PokemonStartScreen> {

  Pokemon pokemonSelected = starters.first;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          PokeHeader("Escolha seu Pokémon inicial"),
          PokemonCard(pokemon: pokemonSelected)
        ],
      ),
    );
  }
}

class PokeHeader extends StatelessWidget {
  const PokeHeader(this.text, {super.key});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: TextAlign.center,
      style: const TextStyle(
        fontSize: 22,
        fontWeight: FontWeight.bold,
      ),
    );
  }
}

class Pokemon {
  final String name;
  final String image;

  Pokemon({required this.name, required this.image});
}

class PokemonCard extends StatelessWidget{
  const PokemonCard({super.key, required this.pokemon});
  final Pokemon pokemon;

  @override
  Widget build(BuildContext context){
    return Column(children: [Image.asset(pokemon.image, width: 250, height: 250,),
    Text(pokemon.name, style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
      ),
     ],
    );
  }
}