import 'package:flutter/material.dart';
import 'ticket_screen.dart'; // Import relatif karena berada di folder yang sama (lib/screens)

class FlightListScreen extends StatelessWidget {
  final String asal;
  final String tujuan;

  const FlightListScreen({
    super.key,
    required this.asal,
    required this.tujuan,
  });

  @override
  Widget build(BuildContext context) {
    // Data tiruan maskapai penerbangan
    final flights = [
      {
        "name": "Garuda Indonesia",
        "code": "GA123",
        "price": "Rp 850.000",
      },
      {
        "name": "Lion Air",
        "code": "JT456",
        "price": "Rp 650.000",
      },
      {
        "name": "Citilink",
        "code": "QG789",
        "price": "Rp 750.000",
      },
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA), // Warna dasar aplikasi Anda
      appBar: AppBar(
        title: const Text(
          "Daftar Penerbangan",
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        backgroundColor: Colors.blue,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: flights.length,
        itemBuilder: (context, index) {
          final flight = flights[index];

          return Card(
            color: Colors.white,
            elevation: 0,
            margin: const EdgeInsets.only(bottom: 16),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  // Nama Maskapai
                  Text(
                    flight["name"]!,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 5),
                  // Kode Penerbangan
                  Text(
                    flight["code"]!,
                    style: const TextStyle(color: Colors.grey, fontSize: 12),
                  ),
                  const Divider(height: 20),
                  // Rute Penerbangan
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(asal.isEmpty ? "JKT" : asal, style: const TextStyle(fontWeight: FontWeight.w600)),
                      const Padding(
                        padding: EdgeInsets.symmetric(horizontal: 10),
                        child: Icon(Icons.flight_takeoff, color: Colors.blue, size: 18),
                      ),
                      Text(tujuan.isEmpty ? "DPS" : tujuan, style: const TextStyle(fontWeight: FontWeight.w600)),
                    ],
                  ),
                  const SizedBox(height: 15),
                  // Harga Tiket
                  Text(
                    flight["price"]!,
                    style: const TextStyle(
                      color: Colors.blue,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 15),
                  // Tombol Pilih
                  SizedBox(
                    width: double.infinity,
                    height: 40,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                        elevation: 0,
                      ),
                      child: const Text("Pilih", style: TextStyle(fontWeight: FontWeight.bold)),
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const TicketScreen(),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}