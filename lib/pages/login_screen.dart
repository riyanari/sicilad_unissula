import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sicilad_unissula/pages/home_page.dart'; // Untuk setting status bar

// Definisi Warna Kustom yang Lebih Matang dan Profesional
const Color kPrimaryColor = Color(0xFF069240); // Warna Hijau Logo
const Color kDeepGreen = Color(0xFF023C1F); // Hijau Sangat Gelap (Hampir Hitam)
const Color kMutedGold = Color(0xFFC09B59); // Kuning Aksen (Emas Matang)
const Color kBackgroundColor = Color(0xFF1E1E1E); // Latar Belakang Gelap (Dark Mode)
const Color kCardColor = Color(0xFF2B2B2B); // Warna Card yang sedikit lebih terang

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Setting System UI Overlay Style (Status Bar) agar sesuai dengan tema gelap
    SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle.light.copyWith(
      statusBarColor: kDeepGreen,
      statusBarIconBrightness: Brightness.light,
    ));

    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: kBackgroundColor,
      body: Stack(
        children: <Widget>[
          // 1. Latar Belakang Dominan Gelap dengan Sentuhan Hijau
          _buildTopHeader(screenHeight, screenWidth),

          // 2. Konten Utama
          Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.only(top: 80, bottom: 40),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  // Logo dan Welcome Message
                  _buildHeaderArea(),

                  // Card Form Login (Floating on Dark Background)
                  const SizedBox(height: 40.0),
                  _buildLoginFormCard(context),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // --- Widget 1: Latar Belakang Header ---
  Widget _buildTopHeader(double height, double width) {
    return Container(
      height: height * 0.40, // Sedikit lebih pendek
      width: width,
      decoration: BoxDecoration(
        color: kDeepGreen, // Warna Hijau Sangat Gelap
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(60), // Sudut Melengkung Besar
          bottomRight: Radius.circular(60),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.5),
            blurRadius: 25.0,
            offset: const Offset(0, 10),
          ),
        ],
      ),
    );
  }

  // --- Widget 2: Logo dan Judul ---
  Widget _buildHeaderArea() {
    return Column(
      children: [
        // Logo
        Container(
          padding: const EdgeInsets.all(20.0),
          decoration: BoxDecoration(
              color: kPrimaryColor, // Hijau Matang sebagai latar belakang kontras logo
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: kPrimaryColor.withOpacity(0.5),
                  blurRadius: 25,
                  spreadRadius: 2,
                )
              ]
          ),
          child: Image.asset(
            'assets/logo-cilad.png',
            height: 70,
            color: Colors.white, // Jika logo Anda berwarna #069240, set ke putih/emas untuk kontras mewah
          ),
        ),
        const SizedBox(height: 40),
        // Judul
      ],
    );
  }

  // --- Widget 3: Card Form Login (Floating) ---
  Widget _buildLoginFormCard(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 25.0),
      padding: const EdgeInsets.all(30.0),
      decoration: BoxDecoration(
        color: kCardColor, // Warna Card Dark Mode
        borderRadius: BorderRadius.circular(20.0),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.3),
            blurRadius: 30,
            offset: const Offset(0, 15),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          // Input NIM
          _buildTextField(
            label: 'NIM',
            icon: Icons.person_outline,
            keyboardType: TextInputType.number,
          ),

          const SizedBox(height: 25.0),

          // Input Password
          _buildTextField(
            label: 'Kata Sandi',
            icon: Icons.lock_outline,
            isPassword: true,
          ),

          const SizedBox(height: 40.0),

          // Tombol Login
          _buildLoginButton(context),
        ],
      ),
    );
  }

  // --- Reusable TextField dengan Desain Minimalis Dark Mode ---
  Widget _buildTextField({
    required String label,
    required IconData icon,
    TextInputType keyboardType = TextInputType.text,
    bool isPassword = false,
  }) {
    return TextField(
      keyboardType: keyboardType,
      obscureText: isPassword,
      style: const TextStyle(color: Colors.white), // Teks input putih
      decoration: InputDecoration(
        labelText: label,
        labelStyle: TextStyle(color: Colors.grey.shade600),
        prefixIcon: Icon(icon, color: kMutedGold), // Ikon warna Emas Matang
        // Desain Input Matang
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.0),
          borderSide: BorderSide.none,
        ),
        filled: true,
        fillColor: Colors.black38, // Warna isian gelap
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.0),
          borderSide: BorderSide(color: Colors.grey.shade700, width: 1.0),
        ),
        // Aksen Emas Matang pada Focused Border
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.0),
          borderSide: const BorderSide(color: kMutedGold, width: 2.0),
        ),
      ),
    );
  }

  Widget _buildLoginButton(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(30.0),
        gradient: const LinearGradient(
          colors: [kMutedGold, Color(0xFFD6B56D)], // Gradien yang lebih lembut
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
        ),
        boxShadow: [
          BoxShadow(
            color: kMutedGold.withOpacity(0.4),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: ElevatedButton(
        onPressed: () {
          Navigator.of(context).pushReplacement(
            MaterialPageRoute(
              builder: (context) => const HomePage(), // Nama widget home screen Anda
            ),
          );
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.transparent,
          shadowColor: Colors.transparent,
          padding: const EdgeInsets.symmetric(vertical: 8.0),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30.0),
          ),
          elevation: 0,
        ),
        child: const Text(
          'Login',
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w700,
            color: kDeepGreen, // Teks Hijau Gelap agar kontras dengan Emas
            letterSpacing: 1.5,
          ),
        ),
      ),
    );
  }
}