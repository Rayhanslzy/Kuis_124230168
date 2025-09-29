import 'package:flutter/material.dart';
import '../models/game_store.dart';

// Widget reusable untuk menampilkan card game dalam GridView
// Menggunakan StatelessWidget karena tidak ada state internal yang berubah
class GameCard extends StatelessWidget {
  // Properti untuk menerima data game dan function onTap
  final GameStore game;
  final Function() onTap;

  const GameCard({
    Key? key,
    required this.game,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4, // Shadow effect untuk card
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)), // Rounded corners
      child: InkWell(
        onTap: onTap, // Function yang dijalankan ketika card di-tap
        borderRadius: BorderRadius.circular(12), // Border radius konsisten dengan card
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start, // Konten rata kiri
          children: [
            // Section untuk gambar game
            ClipRRect(
              borderRadius: const BorderRadius.vertical(top: Radius.circular(12)), // Rounded top only
              child: Image.network(
                game.imageUrls.first, // Mengambil gambar pertama dari list
                height: 120, // Fixed height untuk konsistensi
                width: double.infinity, // Full width container
                fit: BoxFit.cover, // Crop image untuk mengisi container
                errorBuilder: (context, error, stackTrace) {
                  // Fallback UI jika gambar gagal load
                  return Container(
                    height: 120,
                    color: Colors.grey[300],
                    child: const Icon(Icons.error, color: Colors.grey),
                  );
                },
              ),
            ),
            
            // Section untuk konten text card
            Padding(
              padding: const EdgeInsets.all(12), // Padding konsisten
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Nama game dengan style bold
                  Text(
                    game.name,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                    ),
                    maxLines: 2, // Membatasi maksimal 2 baris
                    overflow: TextOverflow.ellipsis, // ... jika text terlalu panjang
                  ),
                  
                  const SizedBox(height: 4), // Spacer kecil
                  
                  // Harga game dengan warna hijau
                  Text(
                    game.price,
                    style: TextStyle(
                      color: Colors.green[700], // Warna hijau untuk harga
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  
                  const SizedBox(height: 4),
                  
                  // Section rating dengan icon bintang
                  Row(
                    children: [
                      Icon(Icons.star, color: Colors.amber[600], size: 16), // Icon bintang
                      const SizedBox(width: 4), // Spacer kecil
                      Text(
                        game.reviewAverage, // Rating persentase
                        style: const TextStyle(fontSize: 12),
                      ),
                      const SizedBox(width: 8), // Spacer sedang
                      Text(
                        '(${game.reviewCount})', // Jumlah review dalam kurung
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey[600], // Warna secondary
                        ),
                      ),
                    ],
                  ),
                  
                  const SizedBox(height: 4),
                  
                  // Section tags game
                  Wrap(
                    spacing: 4, // Spasi horizontal antar tags
                    children: game.tags.take(2).map((tag) { // Hanya ambil 2 tag pertama
                      return Chip(
                        label: Text(
                          tag,
                          style: const TextStyle(fontSize: 10), // Font size kecil
                        ),
                        materialTapTargetSize: MaterialTapTargetSize.shrinkWrap, // Ukuran compact
                        visualDensity: VisualDensity.compact, // Density compact untuk space efisien
                      );
                    }).toList(), // Convert map result ke List<Widget>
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