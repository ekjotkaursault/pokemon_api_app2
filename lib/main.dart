// ⚔️ Pokémon Galaxy — Ekjot Kaur
// Lab 4 + Lab 5 Final Combined and Fixed
// -------------------------------------------------------------

import 'dart:convert';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

void main() {
  runApp(const PokemonApp());
}

// Root of the application
class PokemonApp extends StatelessWidget {
  const PokemonApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Pokémon Galaxy Battle',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        fontFamily: 'Poppins',
        colorSchemeSeed: Colors.indigo,
      ),
      home: const PokemonListPage(),
    );
  }
}

// =============================================================
// Pokemon List Screen (Lab 4)
// =============================================================
class PokemonListPage extends StatefulWidget {
  const PokemonListPage({super.key});

  @override
  State<PokemonListPage> createState() => _PokemonListPageState();
}

class _PokemonListPageState extends State<PokemonListPage> {
  List<dynamic> _cards = [];
  bool _loading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _fetchCards();
  }

  // Fetches list of Pokemon cards from API
  Future<void> _fetchCards() async {
    try {
      final url = Uri.parse('https://api.pokemontcg.io/v2/cards?pageSize=30');
      final res = await http.get(url);
      if (res.statusCode == 200) {
        final body = json.decode(res.body);
        setState(() {
          _cards = body['data'] as List<dynamic>;
          _loading = false;
        });
      } else {
        setState(() {
          _error = 'Failed to load data (${res.statusCode})';
          _loading = false;
        });
      }
    } catch (e) {
      setState(() {
        _error = 'Network error: $e';
        _loading = false;
      });
    }
  }

  // Displays enlarged Pokemon card in a dialog
  void _showPokemonDialog(String name, String imageUrl) {
    showDialog(
      context: context,
      builder: (_) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        insetPadding: const EdgeInsets.all(20),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ConstrainedBox(
                constraints: const BoxConstraints(
                  maxHeight: 500, // Prevents overflow on smaller screens
                ),
                child: Image.network(imageUrl, fit: BoxFit.contain),
              ),
              Padding(
                padding: const EdgeInsets.all(12),
                child: Text(
                  name,
                  style: const TextStyle(
                      fontSize: 20, fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // AppBar with button to go to Battle Page
      appBar: AppBar(
        title: const Text(
          'Pokémon Cards',
          style: TextStyle(
              color: Colors.white, fontWeight: FontWeight.bold, fontSize: 22),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            tooltip: "Go to Battle Mode",
            icon: const Icon(Icons.sports_martial_arts, color: Colors.white),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const PokemonBattlePage()),
              );
            },
          ),
        ],
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF4FACFE), Color(0xFF00F2FE)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
      ),

      // List of Pokemon cards
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF141E30), Color(0xFF243B55)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: _loading
            ? const Center(child: CircularProgressIndicator())
            : (_error != null)
                ? Center(
                    child: Text(_error!,
                        style: const TextStyle(
                            color: Colors.white, fontSize: 18)),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.all(12),
                    itemCount: _cards.length,
                    itemBuilder: (context, i) {
                      final card = _cards[i];
                      final name = card['name'] ?? 'Unknown';
                      final small = card['images']?['small'];
                      final large =
                          card['images']?['large'] ?? small ?? '';

                      return Card(
                        color: const Color(0xFFf6f6fb),
                        elevation: 4,
                        margin: const EdgeInsets.symmetric(vertical: 8),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16)),
                        child: ListTile(
                          contentPadding: const EdgeInsets.all(10),
                          leading: ClipRRect(
                            borderRadius: BorderRadius.circular(8),
                            child: Image.network(
                              small,
                              width: 60,
                              height: 60,
                              fit: BoxFit.cover,
                            ),
                          ),
                          title: Text(
                            name,
                            style: const TextStyle(
                              fontWeight: FontWeight.w600,
                              color: Colors.black87,
                            ),
                          ),
                          trailing: const Icon(Icons.catching_pokemon_rounded,
                              color: Colors.blueAccent),
                          onTap: () {
                            _showPokemonDialog(name, large);
                          },
                        ),
                      );
                    },
                  ),
      ),
    );
  }
}

// =============================================================
// Battle Mode Screen (Lab 5)
// =============================================================
class PokemonBattlePage extends StatefulWidget {
  const PokemonBattlePage({super.key});

  @override
  State<PokemonBattlePage> createState() => _PokemonBattlePageState();
}

class _PokemonBattlePageState extends State<PokemonBattlePage> {
  Map<String, dynamic>? _card1;
  Map<String, dynamic>? _card2;
  String _result = "";
  bool _loading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _fetchBattleCards();
  }

  // Fetches two random Pokemon cards and compares HP
  Future<void> _fetchBattleCards() async {
    setState(() {
      _loading = true;
      _error = null;
      _result = "";
    });

    await Future.delayed(const Duration(milliseconds: 300));

    try {
      final url = Uri.parse('https://api.pokemontcg.io/v2/cards?pageSize=50');
      final res = await http.get(url);
      if (res.statusCode == 200) {
        final data = json.decode(res.body);
        final List cards = data['data'];
        final random = Random();

        final card1 = cards[random.nextInt(cards.length)];
        final card2 = cards[random.nextInt(cards.length)];

        int hp1 = int.tryParse(card1['hp'] ?? '0') ?? 0;
        int hp2 = int.tryParse(card2['hp'] ?? '0') ?? 0;

        String result;
        if (hp1 > hp2) {
          result = "${card1['name']} Wins! 🎉";
        } else if (hp2 > hp1) {
          result = "${card2['name']} Wins! 🎉";
        } else {
          result = "It’s a Tie! 🤝";
        }

        setState(() {
          _card1 = card1;
          _card2 = card2;
          _result = result;
          _loading = false;
        });
      } else {
        setState(() {
          _error = "Failed to load data (${res.statusCode})";
          _loading = false;
        });
      }
    } catch (e) {
      setState(() {
        _error = "Network error: $e";
        _loading = false;
      });
    }
  }

  // Builds a larger Pokemon card for the battle area
  Widget _buildPokemonCard(Map<String, dynamic>? card) {
    if (card == null) return const SizedBox.shrink();
    final name = card['name'] ?? "Unknown";
    final hp = card['hp'] ?? "0";
    final imageUrl =
        card['images']?['small'] ?? 'https://via.placeholder.com/150';

    return Expanded(
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(
            maxWidth: 380, // Increased width for medium large cards
          ),
          child: Card(
            elevation: 8,
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
            child: Container(
              padding: const EdgeInsets.all(14), // Slightly more padding
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                gradient: const LinearGradient(
                  colors: [Color(0xFF56CCF2), Color(0xFF2F80ED)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Image.network(imageUrl,
                      height: 180, fit: BoxFit.contain), // Larger image
                  const SizedBox(height: 10),
                  Text(name,
                      style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 20,
                          color: Colors.white)),
                  const SizedBox(height: 8),
                  Text("HP: $hp",
                      style: const TextStyle(
                          color: Colors.white70, fontSize: 18)),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pokémon Galaxy Battle ⚔️',
            style: TextStyle(
                color: Colors.white, fontWeight: FontWeight.bold, fontSize: 22)),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF4776E6), Color(0xFF8E54E9)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF0F2027), Color(0xFF203A43), Color(0xFF2C5364)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: _loading
            ? const Center(child: CircularProgressIndicator())
            : _error != null
                ? Center(
                    child: Text(_error!,
                        style:
                            const TextStyle(color: Colors.white, fontSize: 18)))
                : Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          _buildPokemonCard(_card1),
                          const SizedBox(width: 8),
                          _buildPokemonCard(_card2),
                        ],
                      ),
                      const SizedBox(height: 20),
                      Text(_result,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                              color: Colors.amberAccent)),
                      const SizedBox(height: 30),
                      ElevatedButton.icon(
                        onPressed: _fetchBattleCards,
                        icon: const Icon(Icons.refresh),
                        label: const Text("Battle Again",
                            style: TextStyle(fontSize: 18)),
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 28, vertical: 14),
                          backgroundColor: Colors.deepPurpleAccent,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(30)),
                        ),
                      ),
                      const SizedBox(height: 40),
                    ],
                  ),
      ),
    );
  }
}
