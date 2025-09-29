import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../models/game_store.dart';

// Halaman DetailPage untuk menampilkan informasi lengkap tentang game
// Menggunakan StatelessWidget karena data diterima via constructor dan tidak berubah
class DetailPage extends StatelessWidget {
  // Properti untuk menyimpan data game yang diterima dari halaman sebelumnya
  final GameStore game;

  // Constructor dengan required parameter game
  // Data game harus disediakan saat membuat instance DetailPage
  const DetailPage({Key? key, required this.game}) : super(key: key);

  // Fungsi untuk membuka URL store game di browser external
  // Mengimplementasikan konsep url_launcher dari Modul 4
  Future<void> _launchURL(String url) async {
    // Cek apakah URL dapat dibuka
    if (await canLaunch(url)) {
      // Buka URL di browser external
      await launch(url);
    } else {
      // Throw error jika URL tidak dapat dibuka
      throw 'Could not launch $url';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Background color light grey untuk kontras yang baik
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        // Judul appBar menampilkan nama game
        title: Text(game.name),
        // Warna background appBar
        backgroundColor: const Color.fromARGB(255, 195, 0, 255),
        // Warna teks dan icon di appBar
        foregroundColor: Colors.white,
        actions: [
          // Tombol shopping cart di appBar untuk akses cepat ke store
          IconButton(
            icon: const Icon(Icons.bookmark_add),
            onPressed: () => _launchURL(game.linkStore),
          ),
        ],
      ),
      // SingleChildScrollView untuk membuat konten dapat di-scroll
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Section untuk menampilkan carousel gambar game
            SizedBox(
              height: 250, // Fixed height untuk carousel
              child: PageView.builder(
                // Jumlah gambar berdasarkan data game
                itemCount: game.imageUrls.length,
                itemBuilder: (context, index) {
                  return Image.network(
                    // Load gambar dari URL
                    game.imageUrls[index],
                    // Cover mode untuk mengisi container
                    fit: BoxFit.cover,
                    // Error builder untuk handle ketika gambar gagal load
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        color: Colors.grey[300],
                        child: const Icon(Icons.error, size: 50),
                      );
                    },
                  );
                },
              ),
            ),
            
            // Section content utama
            Padding(
              padding: const EdgeInsets.all(20), // Padding konsisten
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start, // Rata kiri
                children: [
                  // Section untuk title dan harga
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween, // Sejajar kiri-kanan
                    children: [
                      // Expanded untuk membuat text title flexible
                      Expanded(
                        child: Text(
                          game.name,
                          style: const TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      // Text harga dengan style khusus
                      Text(
                        game.price,
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.green[700], // Warna hijau untuk harga
                        ),
                      ),
                    ],
                  ),
                  
                  // Spacer antara section
                  const SizedBox(height: 16),
                  
                  // Section untuk tanggal rilis
                  Row(
                    children: [
                      const Icon(Icons.calendar_today, size: 16), // Icon kalender
                      const SizedBox(width: 8), // Spacer horizontal
                      Text(
                        'Released: ${game.releaseDate}', // Text dengan data dinamis
                        style: TextStyle(color: Colors.grey[600]), // Warna secondary
                      ),
                    ],
                  ),
                  
                  const SizedBox(height: 16),
                  
                  // Section untuk rating dan review
                  Row(
                    children: [
                      // Container untuk badge rating
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(
                          color: Colors.amber[50], // Background color subtle
                          borderRadius: BorderRadius.circular(20), // Rounded corners
                        ),
                        child: Row(
                          children: [
                            Icon(Icons.star, color: Colors.amber[600], size: 16), // Icon bintang
                            const SizedBox(width: 4), // Spacer kecil
                            Text(
                              game.reviewAverage, // Rating persentase
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Colors.amber[800], // Warna teks
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 12), // Spacer antara badge dan text review count
                      Text(
                        '${game.reviewCount} reviews', // Jumlah review
                        style: TextStyle(color: Colors.grey[600]),
                      ),
                    ],
                  ),
                  
                  const SizedBox(height: 20),
                  
                  // Section untuk menampilkan tags game
                  Wrap(
                    spacing: 8, // Spacing horizontal antar tags
                    runSpacing: 8, // Spacing vertical antar baris tags
                    children: game.tags.map((tag) {
                      // Convert setiap tag menjadi Chip widget
                      return Chip(
                        label: Text(tag),
                        backgroundColor: Colors.blue[50], // Background color chip
                      );
                    }).toList(), // Convert list tags menjadi list widgets
                  ),
                  
                  const SizedBox(height: 20),
                  
                  // Section tentang game
                  const Text(
                    'Tentang Film Ini', // Section title
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8), // Spacer kecil
                  Text(
                    game.about, // Deskripsi lengkap game
                    style: const TextStyle(fontSize: 16, height: 1.5), // Line height untuk readability
                    textAlign: TextAlign.justify, // Rata kiri-kanan
                  ),
                  
                  const SizedBox(height: 30), // Spacer besar sebelum button
                  
                  // Tombol untuk membuka store
                  SizedBox(
                    width: double.infinity, // Full width button
                    child: ElevatedButton.icon(
                      onPressed: () => _launchURL(game.linkStore), // Launch URL saat ditekan
                      icon: const Icon(Icons.bookmark_add), // Icon shopping bag
                      label: const Text('Go To Wikipedia'), // Text button
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 16), // Padding vertikal
                        backgroundColor: const Color.fromARGB(255, 255, 255, 255), // Warna background button
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}