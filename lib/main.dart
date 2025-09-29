import 'package:flutter/material.dart';
import 'pages/login_page.dart'; // Import halaman login

// Fungsi main adalah entry point aplikasi Flutter
// Dipanggil pertama kali ketika aplikasi dijalankan
void main() {
  // runApp menjalankan aplikasi Flutter dengan widget MyApp sebagai root
  runApp(const MyApp());
}

// MyApp adalah root widget dari aplikasi
// Menggunakan StatelessWidget karena konfigurasi tidak berubah selama runtime
class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // Title aplikasi yang ditampilkan di task manager
      title: 'Bioskop Rere', // Diubah menjadi Silent Hill Store
      // Theme data untuk mengatur tampilan global aplikasi
      theme: ThemeData(
        primarySwatch: Colors.blue, // Warna primary utama aplikasi
        visualDensity: VisualDensity.adaptivePlatformDensity, // Density yang adaptif dengan platform
      ),
      // Home page yang pertama kali ditampilkan saat aplikasi dibuka
      // Diubah dari HomePage menjadi LoginPage
      home: const LoginPage(),
      // Menyembunyikan banner debug di corner aplikasi
      debugShowCheckedModeBanner: false,
    );
  }
}

// Catatan tentang konfigurasi MaterialApp:
// - MaterialApp adalah widget wrapper yang menyediakan material design
// - ThemeData mengatur konsistensi visual seluruh aplikasi
// - primarySwatch: Colors.blue menentukan palette warna utama
// - visualDensity mengatur kerapatan layout sesuai platform (iOS/Android)
// - home: LoginPage() menentukan halaman login sebagai halaman pertama

// Struktur aplikasi yang baru:
// MyApp (MaterialApp)
// └── LoginPage (StatefulWidget)
//     └── HomePage (StatefulWidget)
//         └── GridView dengan GameCard widgets
//             └── Navigation ke DetailPage saat di-tap

// Untuk pengembangan selanjutnya:
// - Dapat ditambahkan routes untuk navigation yang lebih kompleks
// - Dapat ditambahkan custom theme dengan color scheme yang lebih detail
// - Dapat ditambahkan localization untuk multi-bahasa
// - Dapat ditambahkan provider untuk state management jika diperlukan