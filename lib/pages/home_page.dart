import 'package:flutter/material.dart';
import '../models/game_store.dart';
import '../widgets/game_card.dart';
import 'detail_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Game Store'),
        backgroundColor: Colors.blue[800],
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: GridView.builder(
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
            childAspectRatio: 0.7,
          ),
          itemCount: gameList.length,
          itemBuilder: (context, index) {
            final game = gameList[index];
            return GameCard(
              game: game,
              onTap: () {
                // Navigasi ke Detail Page (Modul 4 - Navigation)
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => DetailPage(game: game),
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}