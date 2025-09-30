import 'package:flutter/material.dart';
import 'package:latihankuis/pages/home_page.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}
class _LoginPageState extends State<LoginPage> {
  final usernameC = TextEditingController();
  final passwordC = TextEditingController();
  bool isLoginSuccess = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF5D4037), // 🔸 Background coklat tua
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 40),
          child: Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: Colors.white, // 🔸 Card putih biar kontras
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: Colors.black,
                  blurRadius: 10,
                  offset: const Offset(2, 4),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // 🔹 Logo atau ikon
                const Icon(
                  Icons.movie_creation_outlined,
                  size: 80,
                  color: Color(0xFF795548), // coklat medium
                ),
                const SizedBox(height: 16),

                // 🔹 Judul halaman
                Text(
                  "Selamat Datang di My Movie App",
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF3E2723), // coklat gelap
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  "Silakan login untuk melanjutkan",
                  style: TextStyle(color: Colors.grey, fontSize: 14),
                ),
                const SizedBox(height: 28),
                _usernameField(),
                _passwordField(),
                const SizedBox(height: 24),
                _loginButton(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _usernameField() {
    return TextField(
      controller: usernameC,
      style: const TextStyle(color: Colors.black87),
      decoration: InputDecoration(
        labelText: "Username",
        labelStyle: const TextStyle(color: Color(0xFF5D4037)),
        prefixIcon: const Icon(Icons.person_outline, color: Color(0xFF5D4037)),
        filled: true,
        fillColor: Colors.brown.shade50,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.brown.shade300),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFF5D4037), width: 2),
        ),
      ),
    );
  }

  Widget _passwordField() {
    return Padding(
      padding: const EdgeInsets.only(top: 16.0),
      child: TextField(
        controller: passwordC,
        obscureText: true,
        style: const TextStyle(color: Colors.black87),
        decoration: InputDecoration(
          labelText: "Password",
          labelStyle: const TextStyle(color: Color(0xFF5D4037)),
          prefixIcon: const Icon(Icons.lock_outline, color: Color(0xFF5D4037)),
          filled: true,
          fillColor: Colors.brown.shade50,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: Colors.brown.shade300),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Color(0xFF5D4037), width: 2),
          ),
        ),
      ),
    );
  }

  Widget _loginButton() {
    return SizedBox(
      width: double.infinity,
      height: 50,
      child: ElevatedButton(
        onPressed: _login,
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF795548), // 🔸 Coklat medium
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          elevation: 5,
        ),
        child: const Text(
          "Login",
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
      ),
    );
  }

  void _login() {
    String text = "";
    String username = usernameC.text;
    String password = passwordC.text;

    if (password == '138' && username.isNotEmpty) {
      setState(() {
        text = "Login Berhasil";
        isLoginSuccess = true;
      });
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => HomePage(username: username)),
      );
    } else {
      setState(() {
        text = "Login Gagal, periksa kembali username/password!";
        isLoginSuccess = false;
      });
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(text),
        backgroundColor: isLoginSuccess ? Colors.green : Colors.red,
        duration: const Duration(seconds: 2),
      ),
    );
  }
}
