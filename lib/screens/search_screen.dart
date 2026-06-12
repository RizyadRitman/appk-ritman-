import 'package:flutter/material.dart';
import 'payment_screen.dart'; // Mengimport halaman pembayaran agar bisa dinavigasikan

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  // Controller untuk menangkap input teks dari pengguna
  final TextEditingController _asalController = TextEditingController();
  final TextEditingController _tujuanController = TextEditingController();

  @override
  void dispose() {
    _asalController.dispose();
    _tujuanController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA), // Background abu-abu terang khas aplikasi Anda
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 10),
              // --- JUDUL HALAMAN ---
              const Text(
                'Cari Penerbangan',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 30),

              // --- INPUT KOTA ASAL ---
              TextField(
                controller: _asalController,
                decoration: const InputDecoration(
                  labelText: 'Kota Asal',
                  labelStyle: TextStyle(color: Colors.grey),
                  enabledBorder: UnderlineInputBorder(
                    borderSide: BorderSide(color: Colors.grey),
                  ),
                  focusedBorder: UnderlineInputBorder(
                    borderSide: BorderSide(color: Colors.blue, width: 2),
                  ),
                  prefixIcon: Icon(Icons.flight_takeoff, color: Colors.blue),
                ),
              ),
              const SizedBox(height: 20),

              // --- INPUT KOTA TUJUAN ---
              TextField(
                controller: _tujuanController,
                decoration: const InputDecoration(
                  labelText: 'Kota Tujuan',
                  labelStyle: TextStyle(color: Colors.grey),
                  enabledBorder: UnderlineInputBorder(
                    borderSide: BorderSide(color: Colors.grey),
                  ),
                  focusedBorder: UnderlineInputBorder(
                    borderSide: BorderSide(color: Colors.blue, width: 2),
                  ),
                  prefixIcon: Icon(Icons.flight_land, color: Colors.blue),
                ),
              ),
              const SizedBox(height: 40),

              // --- TOMBOL CARI (Navigasi ke Payment) ---
              Center(
                child: SizedBox(
                  width: 150, // Lebar tombol disesuaikan dengan screenshot kapsul Anda
                  height: 45,
                  child: ElevatedButton(
                    onPressed: () {
                      // Berpindah ke halaman pembayaran saat tombol klik
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const PaymentScreen(),
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFECEFF1), // Warna latar abu-abu soft sesuai gambar
                      foregroundColor: Colors.blue[800], // Warna teks biru jernih
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(25), // Membuat bentuk tombol lonjong (kapsul)
                        side: BorderSide(color: Colors.grey.shade300),
                      ),
                    ),
                    child: const Text(
                      'Cari',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}