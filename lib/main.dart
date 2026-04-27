import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  bool isFollowing = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Botão Social'),
        backgroundColor: Colors.blue,
      ),
      body: Container(
        // Aqui é onde a imagem ou cor vai aparecer
        decoration: BoxDecoration(
          image: isFollowing
              ? const DecorationImage(
                  image: NetworkImage('https://picsum.photos/800/600'), // Imagem da internet para teste
                  fit: BoxFit.cover,
                )
              : null,
          color: isFollowing ? null : Colors.white,
        ),
        child: Center(
          child: ElevatedButton(
            onPressed: () {
              setState(() {
                isFollowing = !isFollowing;
              });
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: isFollowing ? Colors.grey : Colors.blue,
              padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 20),
            ),
            child: Text(
              isFollowing ? 'Seguindo' : 'Seguir',
              style: const TextStyle(fontSize: 20, color: Colors.white),
            ),
          ),
        ),
      ),
    );
  }
}