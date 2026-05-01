import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'My Application',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'My Application'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Couleur de fond rose comme sur le schéma
      backgroundColor: Colors.pink[100],

      appBar: AppBar(
        backgroundColor: Colors.indigo,
        title: Text(widget.title, style: const TextStyle(color: Colors.white)),
        actions: [
          IconButton(
            icon: const Icon(Icons.more_vert, color: Colors.white),
            onPressed: () {},
          ),
        ],
      ),

      // Corps principal avec le texte "Bienvenue" au centre
      body: const Center(
        child: Text(
          'Bienvenue',
          style: TextStyle(
            fontSize: 40, // Taille de texte grande
            color: Colors.indigo, // Couleur de texte indigo/violet
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      // Bouton "VALIDER" en bas de l'écran
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.only(bottom: 20.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextButton(
              onPressed: () {
                // Rien ne se produit (comme demandé)
              },
              child: const Text(
                'VALIDER',
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.black54,
                  letterSpacing: 1.5,
                ),
              ),
            ),
          ],
        ),
      ),

      // FloatingActionButton avec icône email (rose) comme sur le schéma
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // Rien ne se produit
        },
        backgroundColor: Colors.pink,
        child: const Icon(Icons.email, color: Colors.white),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endDocked,
    );
  }
}
