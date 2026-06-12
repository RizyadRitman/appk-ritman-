import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Tiket App',
      theme: ThemeData(
        primaryColor: const Color(0xFF1976D2),
        fontFamily: 'Roboto',
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF1976D2)),
        useMaterial3: true,
      ),
      home: const MainNavigationScreen(),
    );
  }
}

// =========================================================================
// STATE MANAGEMENT UNTUK TIKET (PESAWAT, HOTEL, KERETA, LAINNYA)
// =========================================================================
class ActiveTicketManager {
  // Tiket Pesawat
  static String fromCity = "-";
  static String toCity = "-";
  static String passengerName = "Belum ada tiket";
  static String bookingCode = "-";
  static bool hasTicket = false;
  static String ticketType = "Pesawat";

  // Tiket Hotel
  static String hotelName = "-";
  static String hotelCity = "-";
  static String guestName = "-";
  static String hotelBookingCode = "-";
  static bool hasHotelTicket = false;

  // Tiket Kereta
  static String trainFrom = "-";
  static String trainTo = "-";
  static String trainPassenger = "-";
  static String trainBookingCode = "-";
  static bool hasTrainTicket = false;

  // Tiket Lainnya (Umum/Aktivitas)
  static String otherServiceName = "-";
  static String otherLocation = "-";
  static String otherCustomer = "-";
  static String otherBookingCode = "-";
  static bool hasOtherTicket = false;

  static void setTicket(String from, String to, String name, String code) {
    fromCity = from;
    toCity = to;
    passengerName = name;
    bookingCode = code;
    hasTicket = true;
    ticketType = "Pesawat";
  }

  static void setHotelTicket(String hotel, String city, String guest, String code) {
    hotelName = hotel;
    hotelCity = city;
    guestName = guest;
    hotelBookingCode = code;
    hasHotelTicket = true;
  }

  static void setTrainTicket(String from, String to, String passenger, String code) {
    trainFrom = from;
    trainTo = to;
    trainPassenger = passenger;
    trainBookingCode = code;
    hasTrainTicket = true;
  }

  static void setOtherTicket(String service, String location, String customer, String code) {
    otherServiceName = service;
    otherLocation = location;
    otherCustomer = customer;
    otherBookingCode = code;
    hasOtherTicket = true;
  }

  static void resetTicket() {
    fromCity = "-";
    toCity = "-";
    passengerName = "Belum ada tiket";
    bookingCode = "-";
    hasTicket = false;
    ticketType = "Pesawat";
  }

  static void resetHotelTicket() {
    hotelName = "-";
    hotelCity = "-";
    guestName = "-";
    hotelBookingCode = "-";
    hasHotelTicket = false;
  }

  static void resetTrainTicket() {
    trainFrom = "-";
    trainTo = "-";
    trainPassenger = "-";
    trainBookingCode = "-";
    hasTrainTicket = false;
  }

  static void resetOtherTicket() {
    otherServiceName = "-";
    otherLocation = "-";
    otherCustomer = "-";
    otherBookingCode = "-";
    hasOtherTicket = false;
  }
}

// =========================================================================
// 1. WIDGET NAVIGASI UTAMA (BOTTOM BAR)
// =========================================================================
class MainNavigationScreen extends StatefulWidget {
  const MainNavigationScreen({super.key});

  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  int _currentIndex = 0;

  Widget _getScreen(int index) {
    switch (index) {
      case 0:
        return const HomeScreen();
      case 1:
        return const FlightSearchDashboard();
      case 2:
        return const E_TicketScreen();
      case 3:
        return const ProfileScreen();
      default:
        return const HomeScreen();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _getScreen(_currentIndex),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
        type: BottomNavigationBarType.fixed,
        selectedItemColor: const Color(0xFF1976D2),
        unselectedItemColor: Colors.grey,
        showUnselectedLabels: true,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Search'),
          BottomNavigationBarItem(icon: Icon(Icons.confirmation_number), label: 'Ticket'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}

// =========================================================================
// 2. HALAMAN PROFIL
// =========================================================================
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Profil Saya")),
      body: const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(radius: 50, child: Icon(Icons.person, size: 50)),
            SizedBox(height: 20),
            Text("Nama: Pengguna Demo", style: TextStyle(fontSize: 18)),
            Text("Email: user@example.com", style: TextStyle(color: Colors.grey)),
          ],
        ),
      ),
    );
  }
}

// =========================================================================
// 3. HALAMAN BERANDA (HOME)
// =========================================================================
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  void _navigateToHotelSearch(BuildContext context) {
    Navigator.push(context, MaterialPageRoute(builder: (_) => const HotelSearchScreen()));
  }

  void _navigateToTrainSearch(BuildContext context) {
    Navigator.push(context, MaterialPageRoute(builder: (_) => const TrainSearchScreen()));
  }

  void _navigateToOtherServices(BuildContext context) {
    Navigator.push(context, MaterialPageRoute(builder: (_) => const OtherServicesScreen()));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FB),
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 25),
                decoration: const BoxDecoration(color: Color(0xFF2196F3)),
                child: const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Halo ✈️", style: TextStyle(color: Colors.white, fontSize: 16)),
                    SizedBox(height: 8),
                    Text("Cari Tiket & Hotel", style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
                    SizedBox(height: 5),
                    Text(
                      "Temukan penerbangan, hotel, kereta, dan aktivitas terbaik",
                      style: TextStyle(color: Colors.white70, fontSize: 13),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 25),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _MenuItem(
                      icon: Icons.flight,
                      label: "Pesawat",
                      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const FlightSearchDashboard())),
                    ),
                    _MenuItem(
                      icon: Icons.hotel,
                      label: "Hotel",
                      onTap: () => _navigateToHotelSearch(context),
                    ),
                    _MenuItem(
                      icon: Icons.train,
                      label: "Kereta",
                      onTap: () => _navigateToTrainSearch(context),
                    ),
                    _MenuItem(
                      icon: Icons.more_horiz,
                      label: "Lain",
                      onTap: () => _navigateToOtherServices(context),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 25),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Container(
                  height: 140,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(colors: [Color(0xFFFF9800), Color(0xFFFF5722)]),
                    borderRadius: BorderRadius.circular(15),
                    boxShadow: [BoxShadow(color: Colors.orange.withOpacity(0.3), blurRadius: 10, offset: const Offset(0, 5))],
                  ),
                  child: const Center(
                    child: Text(
                      "Promo Tiket & Hotel Hingga 50%",
                      style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 25),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 16),
                child: Text("Destinasi Populer", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              ),
              const SizedBox(height: 15),
              SizedBox(
                height: 180,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  physics: const BouncingScrollPhysics(),
                  children: [
                    _DestinationCard(city: "Jakarta", price: "Rp 650.000", onTap: () => _buyDirectTicket(context, "Surabaya", "Jakarta", 650000)),
                    _DestinationCard(city: "Bali", price: "Rp 850.000", onTap: () => _buyDirectTicket(context, "Jakarta", "Bali", 850000)),
                    _DestinationCard(city: "Surabaya", price: "Rp 550.000", onTap: () => _buyDirectTicket(context, "Jakarta", "Surabaya", 550000)),
                  ],
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  void _buyDirectTicket(BuildContext context, String from, String to, int price) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => BookingScreen(
          fromCity: from,
          toCity: to,
          airline: "Penerbangan Populer",
          timeRange: "08:00 - 10:00",
          basePrice: price,
        ),
      ),
    );
  }
}

// =========================================================================
// 4. DASHBOARD SEARCH PESAWAT
// =========================================================================
class FlightSearchDashboard extends StatefulWidget {
  const FlightSearchDashboard({super.key});

  @override
  State<FlightSearchDashboard> createState() => _FlightSearchDashboardState();
}

class _FlightSearchDashboardState extends State<FlightSearchDashboard> {
  final _fromController = TextEditingController();
  final _toController = TextEditingController();

  final List<Map<String, dynamic>> _allOffers = [
    {"airline": "Garuda Indonesia Premium", "class": "Ekonomi", "time": "07:00 - 08:50", "price": 1250000, "tag": "jakarta"},
    {"airline": "Citilink Hemat", "class": "Ekonomi", "time": "11:15 - 13:00", "price": 650000, "tag": "jakarta"},
    {"airline": "Batik Air Stay", "class": "Ekonomi", "time": "14:00 - 16:15", "price": 850000, "tag": "bali"},
    {"airline": "AirAsia Promo", "class": "Ekonomi", "time": "09:30 - 11:45", "price": 790000, "tag": "bali"},
    {"airline": "Lion Air Regular", "class": "Ekonomi", "time": "16:45 - 18:20", "price": 550000, "tag": "surabaya"},
  ];

  List<Map<String, dynamic>> get _filteredOffers {
    String query = _toController.text.trim().toLowerCase();
    if (query.isEmpty) return _allOffers;
    return _allOffers.where((offer) => offer['tag'].toString().contains(query)).toList();
  }

  String _formatRupiah(int amount) {
    return "Rp ${amount.toString().replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (Match m) => '${m[1]}.')}";
  }

  @override
  void dispose() {
    _fromController.dispose();
    _toController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FB),
      appBar: AppBar(
        title: const Text("Cari Penerbangan"),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black87,
        elevation: 0.5,
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            color: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text("Kota Asal", style: TextStyle(color: Colors.grey, fontSize: 13)),
                TextField(
                  controller: _fromController,
                  onChanged: (value) => setState(() {}),
                  decoration: const InputDecoration(
                    hintText: "Masukkan kota asal (Contoh: Jakarta)",
                    focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.black54)),
                  ),
                ),
                const SizedBox(height: 20),
                const Text("Kota Tujuan", style: TextStyle(color: Colors.grey, fontSize: 13)),
                TextField(
                  controller: _toController,
                  onChanged: (value) => setState(() {}),
                  decoration: const InputDecoration(
                    hintText: "Masukkan kota tujuan (Contoh: Bali)",
                    focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.black54)),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 10),
            child: Text(
              _toController.text.isEmpty 
                  ? "Rekomendasi Penawaran E-Tiket" 
                  : "Penawaran E-Tiket ke ${_toController.text}",
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15, color: Colors.black87),
            ),
          ),
          Expanded(
            child: _filteredOffers.isEmpty
                ? const Center(child: Text("Tidak ada penawaran penerbangan khusus rute ini", style: TextStyle(color: Colors.grey)))
                : ListView.builder(
                    itemCount: _filteredOffers.length,
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemBuilder: (context, index) {
                      final item = _filteredOffers[index];
                      return Card(
                        margin: const EdgeInsets.only(bottom: 12),
                        elevation: 1,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        child: ListTile(
                          contentPadding: const EdgeInsets.all(15),
                          title: Text(item['airline'], style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                          subtitle: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const SizedBox(height: 4),
                              Text("Jam: ${item['time']} | ${item['class']}", style: const TextStyle(color: Colors.grey, fontSize: 13)),
                              const SizedBox(height: 6),
                              Text("Rute alternatif penawaran aktif", style: TextStyle(color: Colors.blue.shade700, fontSize: 11, fontWeight: FontWeight.bold)),
                            ],
                          ),
                          trailing: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text(_formatRupiah(item['price']), style: const TextStyle(color: Colors.blue, fontWeight: FontWeight.bold, fontSize: 15)),
                              const SizedBox(height: 5),
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                decoration: BoxDecoration(color: const Color(0xFF1976D2), borderRadius: BorderRadius.circular(20)),
                                child: const Text("Pesan", style: TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.bold)),
                              )
                            ],
                          ),
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => BookingScreen(
                                  fromCity: _fromController.text.isEmpty ? "Jakarta" : _fromController.text,
                                  toCity: item['tag'].toUpperCase(),
                                  airline: item['airline'],
                                  timeRange: item['time'],
                                  basePrice: item['price'],
                                ),
                              ),
                            );
                          },
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

// =========================================================================
// 5. HALAMAN SEARCH HOTEL
// =========================================================================
class HotelSearchScreen extends StatelessWidget {
  const HotelSearchScreen({super.key});

  final List<Map<String, dynamic>> hotels = const [
    {"name": "Grand Sahid Jaya", "city": "Jakarta", "price": 850000, "star": 5},
    {"name": "Ibis Budget", "city": "Jakarta", "price": 350000, "star": 3},
    {"name": "The Apurva Kempinski", "city": "Bali", "price": 2500000, "star": 5},
    {"name": "Grand Inna Kuta", "city": "Bali", "price": 750000, "star": 4},
    {"name": "Sheraton Surabaya", "city": "Surabaya", "price": 1200000, "star": 5},
  ];

  String _formatRupiah(int amount) {
    return "Rp ${amount.toString().replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (Match m) => '${m[1]}.')}";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Cari Hotel")),
      backgroundColor: const Color(0xFFF5F7FB),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: hotels.length,
        itemBuilder: (context, index) {
          final hotel = hotels[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: Colors.blue.shade100,
                child: Icon(Icons.hotel, color: Colors.blue.shade800),
              ),
              title: Text(hotel['name'], style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("${hotel['city']} • ★ ${hotel['star']}"),
                  Text(_formatRupiah(hotel['price']), style: const TextStyle(color: Colors.green, fontWeight: FontWeight.bold)),
                ],
              ),
              trailing: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => HotelBookingScreen(
                        hotelName: hotel['name'],
                        city: hotel['city'],
                        price: hotel['price'],
                      ),
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF1976D2)),
                child: const Text("Pesan", style: TextStyle(color: Colors.white)),
              ),
            ),
          );
        },
      ),
    );
  }
}

// =========================================================================
// 6. HALAMAN SEARCH KERETA
// =========================================================================
class TrainSearchScreen extends StatelessWidget {
  const TrainSearchScreen({super.key});

  final List<Map<String, dynamic>> trains = const [
    {"name": "Argo Bromo", "from": "Jakarta", "to": "Surabaya", "price": 450000, "time": "08:00 - 15:30"},
    {"name": "Sancaka", "from": "Surabaya", "to": "Yogyakarta", "price": 250000, "time": "06:00 - 11:00"},
    {"name": "Gajayana", "from": "Jakarta", "to": "Malang", "price": 550000, "time": "19:00 - 07:00"},
    {"name": "Taksaka", "from": "Yogyakarta", "to": "Jakarta", "price": 420000, "time": "09:00 - 15:30"},
  ];

  String _formatRupiah(int amount) {
    return "Rp ${amount.toString().replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (Match m) => '${m[1]}.')}";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Cari Kereta")),
      backgroundColor: const Color(0xFFF5F7FB),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: trains.length,
        itemBuilder: (context, index) {
          final train = trains[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: Colors.orange.shade100,
                child: Icon(Icons.train, color: Colors.orange.shade800),
              ),
              title: Text(train['name'], style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("${train['from']} → ${train['to']}"),
                  Text("${train['time']} • ${_formatRupiah(train['price'])}", style: const TextStyle(color: Colors.green, fontWeight: FontWeight.bold)),
                ],
              ),
              trailing: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => TrainBookingScreen(
                        trainName: train['name'],
                        from: train['from'],
                        to: train['to'],
                        price: train['price'],
                        timeRange: train['time'],
                      ),
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF1976D2)),
                child: const Text("Pesan", style: TextStyle(color: Colors.white)),
              ),
            ),
          );
        },
      ),
    );
  }
}

// =========================================================================
// 7. HALAMAN LAYANAN LAINNYA
// =========================================================================
class OtherServicesScreen extends StatelessWidget {
  const OtherServicesScreen({super.key});

  final List<Map<String, dynamic>> services = const [
    {"name": "Bus DAMRI Bandara", "location": "Jakarta", "price": 50000, "type": "Transportasi"},
    {"name": "Travel Galaxy", "location": "Bandung - Jakarta", "price": 120000, "type": "Transportasi"},
    {"name": "Wisata Puncak Pass", "location": "Bogor", "price": 350000, "type": "Aktivitas"},
    {"name": "Snorkeling Pulau Seribu", "location": "Jakarta", "price": 250000, "type": "Aktivitas"},
    {"name": "Rafting Sungai Elo", "location": "Magelang", "price": 180000, "type": "Aktivitas"},
  ];

  String _formatRupiah(int amount) {
    return "Rp ${amount.toString().replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (Match m) => '${m[1]}.')}";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Layanan Lainnya")),
      backgroundColor: const Color(0xFFF5F7FB),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: services.length,
        itemBuilder: (context, index) {
          final service = services[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: Colors.purple.shade100,
                child: Icon(service['type'] == "Transportasi" ? Icons.directions_bus : Icons.celebration, color: Colors.purple.shade800),
              ),
              title: Text(service['name'], style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("${service['location']} • ${service['type']}"),
                  Text(_formatRupiah(service['price']), style: const TextStyle(color: Colors.green, fontWeight: FontWeight.bold)),
                ],
              ),
              trailing: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => OtherBookingScreen(
                        serviceName: service['name'],
                        location: service['location'],
                        price: service['price'],
                        type: service['type'],
                      ),
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF1976D2)),
                child: const Text("Pesan", style: TextStyle(color: Colors.white)),
              ),
            ),
          );
        },
      ),
    );
  }
}

// =========================================================================
// 8. BOOKING PESAWAT
// =========================================================================
class BookingScreen extends StatefulWidget {
  final String fromCity;
  final String toCity;
  final String airline;
  final String timeRange;
  final int basePrice;

  const BookingScreen({
    super.key,
    required this.fromCity,
    required this.toCity,
    required this.airline,
    required this.timeRange,
    required this.basePrice,
  });

  @override
  State<BookingScreen> createState() => _BookingScreenState();
}

class _BookingScreenState extends State<BookingScreen> {
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FB),
      appBar: AppBar(title: const Text("Konfirmasi Penumpang")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Penerbangan: ${widget.airline}", style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            Text("Rute: ${widget.fromCity} Ke ${widget.toCity} (${widget.timeRange})", style: const TextStyle(color: Colors.grey)),
            const Divider(height: 30),
            const Text("Nama Penumpang Utama", style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            TextField(
              controller: _nameController,
              decoration: InputDecoration(
                hintText: "Sesuai Passport / KTP",
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
              ),
            ),
            const SizedBox(height: 15),
            const Text("No Telepon Kontak", style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            TextField(
              controller: _phoneController,
              keyboardType: TextInputType.phone,
              decoration: InputDecoration(
                hintText: "Contoh: 0812xxxx",
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
              ),
            ),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF1976D2)),
                onPressed: () {
                  if (_nameController.text.trim().isEmpty || _phoneController.text.trim().isEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("Nama dan No HP wajib diisi!"), backgroundColor: Colors.red),
                    );
                    return;
                  }
                  String generatedCode = "FL-${(1000 + (widget.basePrice % 9000))}";
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => PaymentScreen(
                        ticketType: "Pesawat",
                        name: _nameController.text.trim(),
                        from: widget.fromCity,
                        to: widget.toCity,
                        code: generatedCode,
                      ),
                    ),
                  );
                },
                child: const Text("Lanjut ke Pembayaran", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
              ),
            )
          ],
        ),
      ),
    );
  }
}

// =========================================================================
// 9. BOOKING HOTEL
// =========================================================================
class HotelBookingScreen extends StatefulWidget {
  final String hotelName;
  final String city;
  final int price;

  const HotelBookingScreen({super.key, required this.hotelName, required this.city, required this.price});

  @override
  State<HotelBookingScreen> createState() => _HotelBookingScreenState();
}

class _HotelBookingScreenState extends State<HotelBookingScreen> {
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Data Tamu Hotel")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Text("Hotel: ${widget.hotelName}", style: const TextStyle(fontWeight: FontWeight.bold)),
            Text("Kota: ${widget.city}", style: const TextStyle(color: Colors.grey)),
            const Divider(),
            TextField(controller: _nameController, decoration: const InputDecoration(labelText: "Nama Tamu")),
            TextField(controller: _phoneController, decoration: const InputDecoration(labelText: "No Telepon")),
            const Spacer(),
            ElevatedButton(
              onPressed: () {
                if (_nameController.text.isEmpty) return;
                String code = "HT-${DateTime.now().millisecondsSinceEpoch % 10000}";
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => PaymentScreen(
                      ticketType: "Hotel",
                      name: _nameController.text,
                      hotelName: widget.hotelName,
                      city: widget.city,
                      code: code,
                    ),
                  ),
                );
              },
              child: const Text("Lanjut Bayar"),
            ),
          ],
        ),
      ),
    );
  }
}

// =========================================================================
// 10. BOOKING KERETA
// =========================================================================
class TrainBookingScreen extends StatefulWidget {
  final String trainName;
  final String from;
  final String to;
  final int price;
  final String timeRange;

  const TrainBookingScreen({super.key, required this.trainName, required this.from, required this.to, required this.price, required this.timeRange});

  @override
  State<TrainBookingScreen> createState() => _TrainBookingScreenState();
}

class _TrainBookingScreenState extends State<TrainBookingScreen> {
  final _nameController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Data Penumpang Kereta")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Text("${widget.trainName} (${widget.from} → ${widget.to})"),
            Text("Jam: ${widget.timeRange}"),
            const Divider(),
            TextField(controller: _nameController, decoration: const InputDecoration(labelText: "Nama Penumpang")),
            const Spacer(),
            ElevatedButton(
              onPressed: () {
                String code = "TR-${DateTime.now().millisecondsSinceEpoch % 10000}";
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => PaymentScreen(
                      ticketType: "Kereta",
                      name: _nameController.text,
                      from: widget.from,
                      to: widget.to,
                      code: code,
                    ),
                  ),
                );
              },
              child: const Text("Lanjut Bayar"),
            ),
          ],
        ),
      ),
    );
  }
}

// =========================================================================
// 11. BOOKING LAYANAN LAINNYA
// =========================================================================
class OtherBookingScreen extends StatefulWidget {
  final String serviceName;
  final String location;
  final int price;
  final String type;

  const OtherBookingScreen({super.key, required this.serviceName, required this.location, required this.price, required this.type});

  @override
  State<OtherBookingScreen> createState() => _OtherBookingScreenState();
}

class _OtherBookingScreenState extends State<OtherBookingScreen> {
  final _nameController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Data Pemesan")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Text("${widget.serviceName} (${widget.type})", style: const TextStyle(fontWeight: FontWeight.bold)),
            Text("Lokasi: ${widget.location}"),
            const Divider(),
            TextField(controller: _nameController, decoration: const InputDecoration(labelText: "Nama Pemesan")),
            const Spacer(),
            ElevatedButton(
              onPressed: () {
                String code = "OT-${DateTime.now().millisecondsSinceEpoch % 10000}";
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => PaymentScreen(
                      ticketType: "Lainnya",
                      name: _nameController.text,
                      serviceName: widget.serviceName,
                      location: widget.location,
                      code: code,
                    ),
                  ),
                );
              },
              child: const Text("Lanjut Bayar"),
            ),
          ],
        ),
      ),
    );
  }
}

// =========================================================================
// 12. HALAMAN PEMBAYARAN (UNIVERSAL)
// =========================================================================
class PaymentScreen extends StatefulWidget {
  final String ticketType;
  final String name;
  final String? from;
  final String? to;
  final String? hotelName;
  final String? city;
  final String? serviceName;
  final String? location;
  final String code;

  const PaymentScreen({
    super.key,
    required this.ticketType,
    required this.name,
    this.from,
    this.to,
    this.hotelName,
    this.city,
    this.serviceName,
    this.location,
    required this.code,
  });

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  String paymentMethod = "QRIS";

  String get _title {
    switch (widget.ticketType) {
      case "Pesawat":
        return "Pembayaran Tiket Pesawat";
      case "Hotel":
        return "Pembayaran Hotel";
      case "Kereta":
        return "Pembayaran Tiket Kereta";
      default:
        return "Pembayaran Layanan";
    }
  }

  String get _summaryText {
    switch (widget.ticketType) {
      case "Pesawat":
        return "${widget.from} ➔ ${widget.to}";
      case "Hotel":
        return "${widget.hotelName} (${widget.city})";
      case "Kereta":
        return "${widget.from} ➔ ${widget.to}";
      default:
        return "${widget.serviceName} - ${widget.location}";
    }
  }

  String _formatRupiah(int amount) {
    return "Rp ${amount.toString().replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (Match m) => '${m[1]}.')}";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FB),
      appBar: AppBar(title: Text(_title)),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Card(
              elevation: 2,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              child: ListTile(
                contentPadding: const EdgeInsets.all(15),
                title: Text(_summaryText, style: const TextStyle(fontWeight: FontWeight.bold)),
                subtitle: Text("Kode Booking: ${widget.code}\nAtas nama: ${widget.name}"),
              ),
            ),
            const SizedBox(height: 20),
            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "Metode Pembayaran",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 10),
            Card(
              child: Column(
                children: [
                  RadioListTile<String>(
                    value: "QRIS",
                    groupValue: paymentMethod,
                    title: const Text("QRIS"),
                    onChanged: (value) => setState(() => paymentMethod = value!),
                  ),
                  RadioListTile<String>(
                    value: "Transfer Bank",
                    groupValue: paymentMethod,
                    title: const Text("Transfer Bank"),
                    onChanged: (value) => setState(() => paymentMethod = value!),
                  ),
                  RadioListTile<String>(
                    value: "E-Wallet",
                    groupValue: paymentMethod,
                    title: const Text("E-Wallet"),
                    onChanged: (value) => setState(() => paymentMethod = value!),
                  ),
                ],
              ),
            ),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF1976D2)),
                onPressed: () {
                  // Simpan tiket sesuai jenis
                  switch (widget.ticketType) {
                    case "Pesawat":
                      ActiveTicketManager.setTicket(widget.from!, widget.to!, widget.name, widget.code);
                      break;
                    case "Hotel":
                      ActiveTicketManager.setHotelTicket(widget.hotelName!, widget.city!, widget.name, widget.code);
                      break;
                    case "Kereta":
                      ActiveTicketManager.setTrainTicket(widget.from!, widget.to!, widget.name, widget.code);
                      break;
                    case "Lainnya":
                      ActiveTicketManager.setOtherTicket(widget.serviceName!, widget.location!, widget.name, widget.code);
                      break;
                  }

                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (_) => SuccessScreen(
                        ticketType: widget.ticketType,
                        name: widget.name,
                        from: widget.from,
                        to: widget.to,
                        hotelName: widget.hotelName,
                        city: widget.city,
                        serviceName: widget.serviceName,
                        location: widget.location,
                        code: widget.code,
                      ),
                    ),
                  );
                },
                child: const Text("Bayar Sekarang", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// =========================================================================
// 13. HALAMAN SUKSES
// =========================================================================
class SuccessScreen extends StatelessWidget {
  final String ticketType;
  final String name;
  final String? from;
  final String? to;
  final String? hotelName;
  final String? city;
  final String? serviceName;
  final String? location;
  final String code;

  const SuccessScreen({
    super.key,
    required this.ticketType,
    required this.name,
    this.from,
    this.to,
    this.hotelName,
    this.city,
    this.serviceName,
    this.location,
    required this.code,
  });

  String get _message {
    switch (ticketType) {
      case "Pesawat":
        return "E-Tiket rute $from ke $to atas nama $name berhasil diaktifkan.";
      case "Hotel":
        return "Hotel $hotelName di $city atas nama $name berhasil dipesan.";
      case "Kereta":
        return "Tiket kereta rute $from ke $to atas nama $name berhasil diaktifkan.";
      default:
        return "$serviceName di $location atas nama $name berhasil dipesan.";
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(30),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.check_circle, size: 90, color: Colors.green),
              const SizedBox(height: 20),
              const Text("Pembayaran Sukses!", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
              const SizedBox(height: 10),
              Text(
                _message,
                textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.grey, fontSize: 14),
              ),
              const SizedBox(height: 40),
              SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF1976D2)),
                  onPressed: () {
                    Navigator.of(context).popUntil((route) => route.isFirst);
                  },
                  child: const Text("Kembali ke Beranda", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}

// =========================================================================
// 14. HALAMAN E-TICKET (UNIVERSAL)
// =========================================================================
class E_TicketScreen extends StatelessWidget {
  const E_TicketScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FB),
      appBar: AppBar(
        title: const Text("E-Ticket", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
        backgroundColor: const Color(0xFFF5F7FB),
        elevation: 0,
        automaticallyImplyLeading: false,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Tiket Pesawat
            if (ActiveTicketManager.hasTicket)
              _buildTicketCard(
                title: "BOARDING PASS PESAWAT",
                icon: Icons.flight,
                color: Colors.blue,
                child: Column(
                  children: [
                    Text("${ActiveTicketManager.fromCity}  ➔  ${ActiveTicketManager.toCity}",
                        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
                    const SizedBox(height: 10),
                    Text("Nama: ${ActiveTicketManager.passengerName}"),
                    Text("Kode: ${ActiveTicketManager.bookingCode}"),
                  ],
                ),
              ),

            // Tiket Hotel
            if (ActiveTicketManager.hasHotelTicket)
              _buildTicketCard(
                title: "VOUCHER HOTEL",
                icon: Icons.hotel,
                color: Colors.green,
                child: Column(
                  children: [
                    Text("${ActiveTicketManager.hotelName}",
                        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
                    Text("Kota: ${ActiveTicketManager.hotelCity}"),
                    Text("Tamu: ${ActiveTicketManager.guestName}"),
                    Text("Kode: ${ActiveTicketManager.hotelBookingCode}"),
                  ],
                ),
              ),

            // Tiket Kereta
            if (ActiveTicketManager.hasTrainTicket)
              _buildTicketCard(
                title: "TIKET KERETA",
                icon: Icons.train,
                color: Colors.orange,
                child: Column(
                  children: [
                    Text("${ActiveTicketManager.trainFrom}  ➔  ${ActiveTicketManager.trainTo}",
                        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
                    Text("Penumpang: ${ActiveTicketManager.trainPassenger}"),
                    Text("Kode: ${ActiveTicketManager.trainBookingCode}"),
                  ],
                ),
              ),

            // Tiket Lainnya
            if (ActiveTicketManager.hasOtherTicket)
              _buildTicketCard(
                title: "TIKET LAYANAN",
                icon: Icons.celebration,
                color: Colors.purple,
                child: Column(
                  children: [
                    Text("${ActiveTicketManager.otherServiceName}",
                        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
                    Text("Lokasi: ${ActiveTicketManager.otherLocation}"),
                    Text("Pemesan: ${ActiveTicketManager.otherCustomer}"),
                    Text("Kode: ${ActiveTicketManager.otherBookingCode}"),
                  ],
                ),
              ),

            if (!ActiveTicketManager.hasTicket &&
                !ActiveTicketManager.hasHotelTicket &&
                !ActiveTicketManager.hasTrainTicket &&
                !ActiveTicketManager.hasOtherTicket)
              Container(
                padding: const EdgeInsets.symmetric(vertical: 60),
                child: const Column(
                  children: [
                    Icon(Icons.local_activity_outlined, size: 64, color: Colors.grey),
                    SizedBox(height: 15),
                    Text(
                      "Belum ada tiket aktif.\nSilakan pesan tiket terlebih dahulu.",
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.grey, fontSize: 14),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildTicketCard({
    required String title,
    required IconData icon,
    required Color color,
    required Widget child,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [BoxShadow(color: Colors.grey.withOpacity(0.2), blurRadius: 10, spreadRadius: 2)],
      ),
      child: Column(
        children: [
          Row(
            children: [
              Icon(icon, color: color),
              const SizedBox(width: 10),
              Text(title, style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: color)),
            ],
          ),
          const Divider(height: 20),
          child,
          const SizedBox(height: 15),
          Container(
            width: 120,
            height: 100,
            decoration: BoxDecoration(
              border: Border.all(color: Colors.black54, width: 2),
              borderRadius: BorderRadius.circular(8),
            ),
            child: GridView.builder(
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2),
              itemCount: 4,
              itemBuilder: (context, index) {
                return Container(
                  margin: const EdgeInsets.all(6),
                  color: (index == 0 || index == 3) ? Colors.black : Colors.white,
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

// =========================================================================
// WIDGET PENDUKUNG
// =========================================================================
class _MenuItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  const _MenuItem({required this.icon, required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(15),
      child: Column(
        children: [
          CircleAvatar(
            radius: 25,
            backgroundColor: const Color(0xFFE3F2FD),
            child: Icon(icon, color: const Color(0xFF1E88E5)),
          ),
          const SizedBox(height: 8),
          Text(label, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500)),
        ],
      ),
    );
  }
}

class _DestinationCard extends StatelessWidget {
  final String city;
  final String price;
  final VoidCallback onTap;
  const _DestinationCard({required this.city, required this.price, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 140,
      margin: const EdgeInsets.only(right: 15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [BoxShadow(color: Colors.grey.shade200, blurRadius: 5, spreadRadius: 1)],
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        child: Column(
          children: [
            Container(
              height: 90,
              width: double.infinity,
              decoration: const BoxDecoration(
                color: Color(0xFF90CAF9),
                borderRadius: BorderRadius.only(topLeft: Radius.circular(20), topRight: Radius.circular(20)),
              ),
              child: const Center(child: Icon(Icons.flight_takeoff, size: 35, color: Colors.white)),
            ),
            const SizedBox(height: 12),
            Text(city, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
            const SizedBox(height: 4),
            Text(price, style: const TextStyle(color: Colors.blue, fontSize: 13, fontWeight: FontWeight.w500)),
          ],
        ),
      ),
    );
  }
}