import 'package:flutter/material.dart';
// Menggunakan import relatif universal untuk menghindari error 'Target of URI doesn't exist'
import 'payment_screen.dart'; 

class TicketScreen extends StatefulWidget {
  const TicketScreen({super.key});

  @override
  State<TicketScreen> createState() => _TicketScreenState();
}

class _TicketScreenState extends State<TicketScreen> {
  // State untuk Form Pemesanan
  String _selectedClass = 'Ekonomi';
  int _jumlahPenumpang = 1;
  DateTime _selectedDate = DateTime.now();

  // Fungsi untuk memunculkan kalender bawaan material design
  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime.now(),
      lastDate: DateTime(2027),
    );
    if (picked != null && picked != _selectedDate) {
      setState(() {
        _selectedDate = picked;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA), // Warna background abu-abu soft dashboard Anda
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // --- JUDUL MENU ---
              const Text(
                'E-Ticket & Pemesanan',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 20),

              // ==========================================
              // PANEL 1: FORM PEMESANAN TIKET
              // ==========================================
              const Text(
                'Isi Data Pemesanan',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.black87),
              ),
              const SizedBox(height: 10),
              Card(
                color: Colors.white,
                elevation: 0,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Pilih Tanggal
                      ListTile(
                        contentPadding: EdgeInsets.zero,
                        leading: const Icon(Icons.calendar_today, color: Colors.blue),
                        title: const Text('Tanggal Keberangkatan', style: TextStyle(fontSize: 12, color: Colors.grey)),
                        subtitle: Text(
                          "${_selectedDate.day}/${_selectedDate.month}/${_selectedDate.year}",
                          style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: Colors.black87),
                        ),
                        trailing: const Icon(Icons.edit, size: 18),
                        onTap: () => _selectDate(context),
                      ),
                      const Divider(height: 20),

                      // Jumlah Penumpang
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Row(
                            children: [
                              Icon(Icons.person_outline, color: Colors.blue),
                              SizedBox(width: 15),
                              Text('Jumlah Penumpang', style: TextStyle(fontWeight: FontWeight.w500)),
                            ],
                          ),
                          Row(
                            children: [
                              IconButton(
                                icon: const Icon(Icons.remove_circle_outline, color: Colors.grey),
                                onPressed: _jumlahPenumpang > 1 ? () => setState(() => _jumlahPenumpang--) : null,
                              ),
                              Text('$_jumlahPenumpang', style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                              IconButton(
                                icon: const Icon(Icons.add_circle_outline, color: Colors.blue),
                                onPressed: () => setState(() => _jumlahPenumpang++),
                              ),
                            ],
                          )
                        ],
                      ),
                      const Divider(height: 20),

                      // Pilih Kelas Kabin
                      const Text('Kelas Kabin', style: TextStyle(fontSize: 12, color: Colors.grey)),
                      DropdownButtonHideUnderline(
                        child: DropdownButton<String>(
                          value: _selectedClass,
                          isExpanded: true,
                          items: <String>['Ekonomi', 'Bisnis', 'First Class'].map((String value) {
                            return DropdownMenuItem<String>(
                              value: value,
                              child: Text(value, style: const TextStyle(fontWeight: FontWeight.bold)),
                            );
                          }).toList(),
                          onChanged: (newValue) {
                            setState(() {
                              _selectedClass = newValue!;
                            });
                          },
                        ),
                      ),
                      const SizedBox(height: 15),

                      // Tombol Pesan menuju Halaman Pembayaran
                      SizedBox(
                        width: double.infinity,
                        height: 45,
                        child: ElevatedButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(builder: (context) => const PaymentScreen()),
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.blue,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                            elevation: 0,
                          ),
                          child: const Text(
                            'Pesan Sekarang',
                            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 15),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 35),

              // ==========================================
              // PANEL 2: TAMPILAN BOARDING PASS ASLI ANDA
              // ==========================================
              const Text(
                'Tiket Aktif Anda',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.black87),
              ),
              const SizedBox(height: 10),
              Center(
                child: Card(
                  color: Colors.white,
                  elevation: 1,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                  child: Container(
                    width: 300,
                    padding: const EdgeInsets.all(24.0),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Text(
                          'BOARDING PASS',
                          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, letterSpacing: 1),
                        ),
                        const SizedBox(height: 20),
                        const Text(
                          '-  ➔  -',
                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500, color: Colors.grey),
                        ),
                        const SizedBox(height: 15),
                        const Text(
                          'Nama: Belum ada tiket',
                          style: TextStyle(fontWeight: FontWeight.w500, color: Colors.black87),
                        ),
                        const Text(
                          'Kode: -',
                          style: TextStyle(color: Colors.grey),
                        ),
                        const SizedBox(height: 30),
                        Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.black12),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: const Icon(
                            Icons.qr_code_2_rounded,
                            size: 100,
                            color: Colors.black87,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}