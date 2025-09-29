import 'package:flutter/material.dart';
import 'home_page.dart';

// Halaman LoginPage untuk autentikasi pengguna
// Menggunakan StatefulWidget karena ada perubahan state pada form input
class LoginPage extends StatefulWidget {
  const LoginPage({Key? key}) : super(key: key);

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  // Controller untuk form input username dan password
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  
  // Variabel untuk menandai apakah login berhasil atau gagal
  bool _isLoginSuccess = true;

  // Fungsi untuk handle proses login
  void _handleLogin(BuildContext context) {
    final String username = _usernameController.text;
    final String password = _passwordController.text;

    // Validasi login - untuk demo menggunakan username dan password sederhana
    if (username == 'rere' && password == '168') {
      // Login berhasil, navigasi ke HomePage
      setState(() {
        _isLoginSuccess = true;
      });
      
      // Navigasi ke HomePage dengan menghapus halaman login dari stack
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const HomePage()),
      );
    } else {
      // Login gagal, tampilkan pesan error
      setState(() {
        _isLoginSuccess = false;
      });
      
      // Tampilkan snackbar dengan pesan error
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Login salah bloggg!',
            style: TextStyle(color: Colors.white),
          ),
          backgroundColor: Colors.red[800],
          duration: Duration(seconds: 3),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[900], // Background dark theme untuk atmosfer horror
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Header section dengan logo Silent Hill
                const SizedBox(height: 40),
                // Icon horror-themed sebagai pengganti logo
                Icon(
                  Icons.security,
                  size: 80,
                  color: const Color.fromARGB(255, 195, 0, 255),
                ),
                const SizedBox(height: 16),
                // Judul aplikasi
                Text(
                  'BIOSKOP RERE',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: const Color.fromARGB(255, 195, 0, 255),
                    letterSpacing: 2.0,
                  ),
                ),
                const SizedBox(height: 8),
                // Subtitle
                Text(
                  'Enter yourself!',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.grey[400],
                    fontStyle: FontStyle.italic,
                  ),
                ),
                const SizedBox(height: 50),

                // Form login section
                // Username field
                Text(
                  'Username',
                  style: TextStyle(
                    color: Colors.grey[300],
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Container(
                  decoration: BoxDecoration(
                    color: Colors.grey[800],
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color: _isLoginSuccess ? Colors.transparent : Colors.red,
                      width: 1,
                    ),
                  ),
                  child: TextField(
                    controller: _usernameController,
                    style: TextStyle(color: Colors.white),
                    decoration: InputDecoration(
                      hintText: 'Enter your username',
                      hintStyle: TextStyle(color: Colors.grey[500]),
                      border: InputBorder.none,
                      contentPadding: EdgeInsets.all(16),
                      prefixIcon: Icon(Icons.person, color: Colors.grey[500]),
                    ),
                  ),
                ),
                const SizedBox(height: 20),

                // Password field
                Text(
                  'Password',
                  style: TextStyle(
                    color: Colors.grey[300],
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Container(
                  decoration: BoxDecoration(
                    color: Colors.grey[800],
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color: _isLoginSuccess ? Colors.transparent : Colors.red,
                      width: 1,
                    ),
                  ),
                  child: TextField(
                    controller: _passwordController,
                    obscureText: true, // Menyembunyikan teks password
                    style: TextStyle(color: Colors.white),
                    decoration: InputDecoration(
                      hintText: 'Enter your password',
                      hintStyle: TextStyle(color: Colors.grey[500]),
                      border: InputBorder.none,
                      contentPadding: EdgeInsets.all(16),
                      prefixIcon: Icon(Icons.lock, color: Colors.grey[500]),
                    ),
                  ),
                ),
                const SizedBox(height: 30),

                // Login button
                ElevatedButton(
                  onPressed: () => _handleLogin(context),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color.fromARGB(255, 195, 0, 255),
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: const Text(
                    'LOGIN',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
                const SizedBox(height: 20),

                // Demo credentials info
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.grey[800],
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.blue[800]!),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Demo Credentials:',
                        style: TextStyle(
                          color: Colors.blue[300],
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Username: rere',
                        style: TextStyle(color: Colors.grey[300]),
                      ),
                      Text(
                        'Password: 168',
                        style: TextStyle(color: Colors.grey[300]),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 40),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    // Clean up controllers ketika widget di-dispose
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }
}