import 'package:flutter/material.dart';
import '../models/game_store.dart';
import '../widgets/game_card.dart';
import 'detail_page.dart';

// Halaman HomePage yang menampilkan daftar game dalam GridView
// Menggunakan StatefulWidget karena mungkin ada perubahan state di masa depan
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
        title: const Text('Halo Rere!'), // Judul aplikasi diubah ke Silent Hill Store
        backgroundColor: const Color.fromARGB(255, 195, 0, 255), // Warna background appBar konsisten dengan DetailPage
        foregroundColor: Colors.white, // Warna teks putih untuk kontras
      ),
      body: Padding(
        padding: const EdgeInsets.all(16), // Padding di sekitar GridView
        child: GridView.builder(
          // Konfigurasi layout grid
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2, // 2 kolom dalam grid
            crossAxisSpacing: 16, // Spasi horizontal antar item
            mainAxisSpacing: 16, // Spasi vertical antar item
            childAspectRatio: 0.7, // Rasio width:height untuk setiap item
          ),
          itemCount: gameList.length, // Jumlah item berdasarkan data game
          itemBuilder: (context, index) {
            // Ambil data game berdasarkan index
            final game = gameList[index];
            return GameCard(
              game: game, // Pass data game ke widget GameCard
              onTap: () {
                // Navigasi ke Detail Page ketika card di-tap
                // Mengimplementasikan Navigator.push dari Modul 4 - Navigation
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => DetailPage(game: game), // Pass data game ke DetailPage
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