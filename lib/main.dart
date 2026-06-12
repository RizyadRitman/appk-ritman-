import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class AppColor {
  static const blue = Color(0xFF2563EB);
  static const cyan = Color(0xFF06B6D4);
  static const dark = Color(0xFF0F172A);
  static const orange = Color(0xFFF97316);
  static const green = Color(0xFF16A34A);
  static const purple = Color(0xFF7C3AED);
  static const red = Color(0xFFEF4444);
}

class TicketModel {
  final String airline;
  final String from;
  final String to;
  final String fromCode;
  final String toCode;
  final String date;
  final String time;
  final String seatClass;
  final int passengers;
  final int price;
  final String code;

  TicketModel({
    required this.airline,
    required this.from,
    required this.to,
    required this.fromCode,
    required this.toCode,
    required this.date,
    required this.time,
    required this.seatClass,
    required this.passengers,
    required this.price,
    required this.code,
  });
}

String rupiah(int value) {
  final text = value.toString();
  String result = '';

  for (int i = 0; i < text.length; i++) {
    result += text[i];
    int sisa = text.length - i - 1;
    if (sisa > 0 && sisa % 3 == 0) result += '.';
  }

  return 'Rp $result';
}

String formatDate(DateTime date) {
  const bulan = [
    'Januari',
    'Februari',
    'Maret',
    'April',
    'Mei',
    'Juni',
    'Juli',
    'Agustus',
    'September',
    'Oktober',
    'November',
    'Desember',
  ];

  return '${date.day} ${bulan[date.month - 1]} ${date.year}';
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'IsSea Travel',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: AppColor.blue,
        fontFamily: 'Roboto',
      ),
      home: const MainPage(),
    );
  }
}

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int index = 0;
  TicketModel? ticket;

  void pindahHalaman(int halaman) {
    setState(() {
      index = halaman;
    });
  }

  void simpanTiket(TicketModel data) {
    setState(() {
      ticket = data;
      index = 2;
    });
  }

  void hapusTiket() {
    setState(() {
      ticket = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    final halaman = [
      HomePage(
        bukaSearch: () => pindahHalaman(1),
        simpanTiket: simpanTiket,
      ),
      SearchPage(simpanTiket: simpanTiket),
      TicketPage(
        ticket: ticket,
        cariTiket: () => pindahHalaman(1),
        hapusTiket: hapusTiket,
      ),
      const ProfilePage(),
    ];

    return Scaffold(
      body: halaman[index],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: index,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: AppColor.blue,
        unselectedItemColor: Colors.grey,
        onTap: pindahHalaman,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_rounded),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.search_rounded),
            label: 'Search',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.airplane_ticket_rounded),
            label: 'Ticket',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_rounded),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}

class ModernPage extends StatelessWidget {
  final Widget child;

  const ModernPage({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFFE0F2FE),
            Color(0xFFF8FAFC),
            Color(0xFFEDE9FE),
          ],
        ),
      ),
      child: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: child,
        ),
      ),
    );
  }
}

class CardBox extends StatelessWidget {
  final Widget child;
  final VoidCallback? onTap;

  const CardBox({
    super.key,
    required this.child,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final card = Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.07),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: child,
    );

    if (onTap == null) return card;

    return InkWell(
      borderRadius: BorderRadius.circular(24),
      onTap: onTap,
      child: card,
    );
  }
}

class HomePage extends StatelessWidget {
  final VoidCallback bukaSearch;
  final Function(TicketModel) simpanTiket;

  const HomePage({
    super.key,
    required this.bukaSearch,
    required this.simpanTiket,
  });

  TicketModel buatTiket(String tujuan, String kodeTujuan, int harga) {
    return TicketModel(
      airline: 'Garuda Indonesia',
      from: 'Jakarta',
      to: tujuan,
      fromCode: 'CGK',
      toCode: kodeTujuan,
      date: formatDate(DateTime.now().add(const Duration(days: 2))),
      time: '07:30 - 09:50',
      seatClass: 'Ekonomi',
      passengers: 1,
      price: harga,
      code: 'IS-${DateTime.now().millisecondsSinceEpoch.toString().substring(8)}',
    );
  }

  void pilihPromo(BuildContext context) {
    final data = buatTiket('Bali', 'DPS', 850000);
    simpanTiket(data);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Tiket promo berhasil dibuat')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ModernPage(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(30),
              gradient: const LinearGradient(
                colors: [AppColor.blue, AppColor.cyan],
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'IsSea Travel',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 24),
                const Text(
                  'Mulai Perjalananmu',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 30,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Cari tiket pesawat, hotel, kereta, dan layanan perjalanan.',
                  style: TextStyle(color: Colors.white.withOpacity(0.85)),
                ),
                const SizedBox(height: 20),
                ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: AppColor.blue,
                  ),
                  onPressed: bukaSearch,
                  icon: const Icon(Icons.search_rounded),
                  label: const Text('Cari Tiket Sekarang'),
                ),
              ],
            ),
          ),

          const SizedBox(height: 22),

          Row(
            children: [
              menuButton(
                context,
                icon: Icons.flight_takeoff,
                title: 'Pesawat',
                color: AppColor.blue,
                onTap: bukaSearch,
              ),
              menuButton(
                context,
                icon: Icons.hotel,
                title: 'Hotel',
                color: AppColor.purple,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const HotelPage()),
                  );
                },
              ),
              menuButton(
                context,
                icon: Icons.train,
                title: 'Kereta',
                color: AppColor.orange,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const TrainPage()),
                  );
                },
              ),
              menuButton(
                context,
                icon: Icons.apps,
                title: 'Lain',
                color: AppColor.green,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const OtherPage()),
                  );
                },
              ),
            ],
          ),

          const SizedBox(height: 22),

          CardBox(
            onTap: () => pilihPromo(context),
            child: Row(
              children: [
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Promo Tiket Hingga 50%',
                        style: TextStyle(
                          fontSize: 21,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      SizedBox(height: 6),
                      Text('Klik banner ini untuk membuat tiket promo Bali.'),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.all(15),
                  decoration: const BoxDecoration(
                    color: AppColor.orange,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.local_offer,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),

          const Text(
            'Destinasi Populer',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.w900),
          ),
          const SizedBox(height: 12),

          destinationCard(
            context,
            city: 'Bali',
            code: 'DPS',
            price: 850000,
          ),
          destinationCard(
            context,
            city: 'Makassar',
            code: 'UPG',
            price: 720000,
          ),
          destinationCard(
            context,
            city: 'Surabaya',
            code: 'SUB',
            price: 550000,
          ),
        ],
      ),
    );
  }

  Widget menuButton(
    BuildContext context, {
    required IconData icon,
    required String title,
    required Color color,
    required VoidCallback onTap,
  }) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.only(right: 8),
        child: CardBox(
          onTap: onTap,
          child: Column(
            children: [
              Icon(icon, color: color, size: 30),
              const SizedBox(height: 8),
              Text(
                title,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget destinationCard(
    BuildContext context, {
    required String city,
    required String code,
    required int price,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: CardBox(
        onTap: () {
          simpanTiket(buatTiket(city, code, price));
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Tiket ke $city berhasil dibuat')),
          );
        },
        child: Row(
          children: [
            const Icon(Icons.flight_takeoff, color: AppColor.blue, size: 34),
            const SizedBox(width: 14),
            Expanded(
              child: Text(
                city,
                style: const TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ),
            Text(
              rupiah(price),
              style: const TextStyle(
                color: AppColor.orange,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class SearchPage extends StatefulWidget {
  final Function(TicketModel) simpanTiket;

  const SearchPage({super.key, required this.simpanTiket});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  final kota = {
    'Jakarta': 'CGK',
    'Bali': 'DPS',
    'Makassar': 'UPG',
    'Surabaya': 'SUB',
    'Yogyakarta': 'YIA',
    'Mamuju': 'MJU',
  };

  String dari = 'Jakarta';
  String ke = 'Bali';
  String kelas = 'Ekonomi';
  int penumpang = 1;
  DateTime tanggal = DateTime.now().add(const Duration(days: 2));

  int hargaDasar() {
    if (ke == 'Bali') return 850000;
    if (ke == 'Makassar') return 720000;
    if (ke == 'Surabaya') return 550000;
    if (ke == 'Yogyakarta') return 700000;
    return 680000;
  }

  Future<void> pilihTanggal() async {
    final hasil = await showDatePicker(
      context: context,
      initialDate: tanggal,
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );

    if (hasil != null) {
      setState(() {
        tanggal = hasil;
      });
    }
  }

  void cariTiket() {
    showModalBottomSheet(
      context: context,
      showDragHandle: true,
      builder: (sheetContext) {
        final maskapai = [
          ['Garuda Indonesia', '07:30 - 09:50', hargaDasar() + 180000],
          ['Citilink', '12:15 - 14:40', hargaDasar()],
          ['Batik Air', '17:00 - 19:20', hargaDasar() + 90000],
        ];

        return ListView(
          padding: const EdgeInsets.all(20),
          children: [
            const Text(
              'Pilih Penerbangan',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.w900),
            ),
            const SizedBox(height: 14),
            ...maskapai.map((item) {
              final airline = item[0] as String;
              final time = item[1] as String;
              final price = item[2] as int;

              return Card(
                child: ListTile(
                  leading: const Icon(
                    Icons.flight_takeoff,
                    color: AppColor.blue,
                  ),
                  title: Text(
                    airline,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text('$time • ${rupiah(price * penumpang)}'),
                  trailing: ElevatedButton(
                    onPressed: () {
                      final data = TicketModel(
                        airline: airline,
                        from: dari,
                        to: ke,
                        fromCode: kota[dari]!,
                        toCode: kota[ke]!,
                        date: formatDate(tanggal),
                        time: time,
                        seatClass: kelas,
                        passengers: penumpang,
                        price: price * penumpang,
                        code:
                            'IS-${DateTime.now().millisecondsSinceEpoch.toString().substring(8)}',
                      );

                      Navigator.pop(sheetContext);
                      widget.simpanTiket(data);

                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('E-ticket berhasil dibuat'),
                        ),
                      );
                    },
                    child: const Text('Pilih'),
                  ),
                ),
              );
            }),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return ModernPage(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Cari Penerbangan',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.w900),
          ),
          const SizedBox(height: 6),
          const Text('Semua form di bawah ini bisa digunakan.'),
          const SizedBox(height: 18),

          CardBox(
            child: Column(
              children: [
                DropdownButtonFormField<String>(
                  value: dari,
                  decoration: const InputDecoration(
                    labelText: 'Dari',
                    prefixIcon: Icon(Icons.flight_takeoff),
                  ),
                  items: kota.keys.map((e) {
                    return DropdownMenuItem(value: e, child: Text(e));
                  }).toList(),
                  onChanged: (v) {
                    if (v != null) setState(() => dari = v);
                  },
                ),

                const SizedBox(height: 14),

                DropdownButtonFormField<String>(
                  value: ke,
                  decoration: const InputDecoration(
                    labelText: 'Ke',
                    prefixIcon: Icon(Icons.flight_land),
                  ),
                  items: kota.keys.map((e) {
                    return DropdownMenuItem(value: e, child: Text(e));
                  }).toList(),
                  onChanged: (v) {
                    if (v != null) setState(() => ke = v);
                  },
                ),

                const SizedBox(height: 14),

                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: const Icon(Icons.calendar_month),
                  title: const Text('Tanggal Berangkat'),
                  subtitle: Text(formatDate(tanggal)),
                  trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                  onTap: pilihTanggal,
                ),

                Row(
                  children: [
                    IconButton.filledTonal(
                      onPressed: penumpang > 1
                          ? () => setState(() => penumpang--)
                          : null,
                      icon: const Icon(Icons.remove),
                    ),
                    Expanded(
                      child: Center(
                        child: Text(
                          '$penumpang Penumpang',
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
                    IconButton.filled(
                      onPressed: () => setState(() => penumpang++),
                      icon: const Icon(Icons.add),
                    ),
                  ],
                ),

                const SizedBox(height: 10),

                DropdownButtonFormField<String>(
                  value: kelas,
                  decoration: const InputDecoration(
                    labelText: 'Kelas',
                    prefixIcon: Icon(Icons.chair),
                  ),
                  items: const [
                    DropdownMenuItem(value: 'Ekonomi', child: Text('Ekonomi')),
                    DropdownMenuItem(value: 'Bisnis', child: Text('Bisnis')),
                    DropdownMenuItem(
                      value: 'First Class',
                      child: Text('First Class'),
                    ),
                  ],
                  onChanged: (v) {
                    if (v != null) setState(() => kelas = v);
                  },
                ),

                const SizedBox(height: 20),

                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: cariTiket,
                    icon: const Icon(Icons.search),
                    label: const Text('Cari Tiket Sekarang'),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class TicketPage extends StatelessWidget {
  final TicketModel? ticket;
  final VoidCallback cariTiket;
  final VoidCallback hapusTiket;

  const TicketPage({
    super.key,
    required this.ticket,
    required this.cariTiket,
    required this.hapusTiket,
  });

  @override
  Widget build(BuildContext context) {
    if (ticket == null) {
      return ModernPage(
        child: Column(
          children: [
            const SizedBox(height: 60),
            const Icon(
              Icons.airplane_ticket_outlined,
              size: 90,
              color: AppColor.blue,
            ),
            const SizedBox(height: 16),
            const Text(
              'Belum Ada Tiket',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.w900),
            ),
            const SizedBox(height: 8),
            const Text(
              'Silakan cari tiket terlebih dahulu.',
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: cariTiket,
              icon: const Icon(Icons.search),
              label: const Text('Cari Tiket'),
            ),
          ],
        ),
      );
    }

    final data = ticket!;

    return ModernPage(
      child: CardBox(
        child: Column(
          children: [
            const Text(
              'BOARDING PASS',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w900,
                letterSpacing: 1,
              ),
            ),
            const SizedBox(height: 18),
            Text(
              '${data.fromCode}  →  ${data.toCode}',
              style: const TextStyle(
                color: AppColor.blue,
                fontSize: 30,
                fontWeight: FontWeight.w900,
              ),
            ),
            const SizedBox(height: 8),
            Text('${data.from} ke ${data.to}'),
            const Divider(height: 30),
            info('Maskapai', data.airline),
            info('Tanggal', data.date),
            info('Waktu', data.time),
            info('Kelas', data.seatClass),
            info('Penumpang', '${data.passengers} orang'),
            info('Kode Booking', data.code),
            info('Total Harga', rupiah(data.price)),
            const SizedBox(height: 18),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.black12),
                borderRadius: BorderRadius.circular(18),
              ),
              child: const Icon(Icons.qr_code_2, size: 120),
            ),
            const SizedBox(height: 18),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Tiket berhasil dibagikan'),
                        ),
                      );
                    },
                    icon: const Icon(Icons.share),
                    label: const Text('Bagikan'),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColor.red,
                    ),
                    onPressed: hapusTiket,
                    icon: const Icon(Icons.cancel),
                    label: const Text('Batalkan'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget info(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 9),
      child: Row(
        children: [
          Expanded(child: Text(label)),
          Expanded(
            child: Text(
              value,
              textAlign: TextAlign.right,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }
}

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  String nama = 'Nama Lengkap';
  String email = 'user@email.com';

  void ubahProfil() {
    final namaC = TextEditingController(text: nama);
    final emailC = TextEditingController(text: email);

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Ubah Profil'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: namaC,
              decoration: const InputDecoration(labelText: 'Nama'),
            ),
            TextField(
              controller: emailC,
              decoration: const InputDecoration(labelText: 'Email'),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Batal'),
          ),
          ElevatedButton(
            onPressed: () {
              setState(() {
                nama = namaC.text;
                email = emailC.text;
              });
              Navigator.pop(context);
            },
            child: const Text('Simpan'),
          ),
        ],
      ),
    );
  }

  void keamanan() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Keamanan Akun'),
        content: const Text('Keamanan akun aktif secara demo.'),
        actions: [
          ElevatedButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Oke'),
          ),
        ],
      ),
    );
  }

  void keluar() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Keluar Akun'),
        content: const Text('Yakin ingin keluar?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Batal'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Berhasil keluar secara demo')),
              );
            },
            child: const Text('Keluar'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ModernPage(
      child: CardBox(
        child: Column(
          children: [
            const CircleAvatar(
              radius: 52,
              backgroundColor: AppColor.blue,
              child: Icon(Icons.person, size: 60, color: Colors.white),
            ),
            const SizedBox(height: 14),
            Text(
              nama,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w900),
            ),
            Text(email),
            const SizedBox(height: 24),
            menuProfile(Icons.edit, 'Ubah Profil', ubahProfil),
            menuProfile(Icons.lock, 'Keamanan Akun', keamanan),
            menuProfile(Icons.logout, 'Keluar Akun', keluar, merah: true),
          ],
        ),
      ),
    );
  }

  Widget menuProfile(
    IconData icon,
    String title,
    VoidCallback onTap, {
    bool merah = false,
  }) {
    return ListTile(
      leading: Icon(icon, color: merah ? AppColor.red : AppColor.blue),
      title: Text(
        title,
        style: TextStyle(
          color: merah ? AppColor.red : AppColor.dark,
          fontWeight: FontWeight.bold,
        ),
      ),
      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      onTap: onTap,
    );
  }
}

class HotelPage extends StatefulWidget {
  const HotelPage({super.key});

  @override
  State<HotelPage> createState() => _HotelPageState();
}

class _HotelPageState extends State<HotelPage> {
  String tujuan = 'Ubud, Bali';
  int kamar = 1;
  int tamu = 2;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ModernPage(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            backButton(context, 'Cari Hotel'),
            CardBox(
              child: Column(
                children: [
                  TextField(
                    decoration: const InputDecoration(
                      labelText: 'Tujuan Hotel',
                      prefixIcon: Icon(Icons.hotel),
                    ),
                    controller: TextEditingController(text: tujuan),
                    onChanged: (v) => tujuan = v,
                  ),
                  counter('Kamar', kamar, () {
                    if (kamar > 1) setState(() => kamar--);
                  }, () {
                    setState(() => kamar++);
                  }),
                  counter('Tamu', tamu, () {
                    if (tamu > 1) setState(() => tamu--);
                  }, () {
                    setState(() => tamu++);
                  }),
                  const SizedBox(height: 15),
                  ElevatedButton(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            'Hotel di $tujuan untuk $kamar kamar berhasil dicari',
                          ),
                        ),
                      );
                    },
                    child: const Text('Cari Hotel'),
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

class TrainPage extends StatefulWidget {
  const TrainPage({super.key});

  @override
  State<TrainPage> createState() => _TrainPageState();
}

class _TrainPageState extends State<TrainPage> {
  int penumpang = 1;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ModernPage(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            backButton(context, 'Tiket Kereta'),
            CardBox(
              child: Column(
                children: [
                  const TextField(
                    decoration: InputDecoration(
                      labelText: 'Stasiun Asal',
                      prefixIcon: Icon(Icons.train),
                    ),
                  ),
                  const TextField(
                    decoration: InputDecoration(
                      labelText: 'Stasiun Tujuan',
                      prefixIcon: Icon(Icons.train),
                    ),
                  ),
                  counter('Penumpang', penumpang, () {
                    if (penumpang > 1) setState(() => penumpang--);
                  }, () {
                    setState(() => penumpang++);
                  }),
                  const SizedBox(height: 15),
                  ElevatedButton(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Jadwal kereta berhasil dicari'),
                        ),
                      );
                    },
                    child: const Text('Cari Jadwal Kereta'),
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

class OtherPage extends StatelessWidget {
  const OtherPage({super.key});

  @override
  Widget build(BuildContext context) {
    final layanan = [
      ['Sewa Mobil', Icons.directions_car],
      ['Bagasi Tambahan', Icons.luggage],
      ['Asuransi', Icons.health_and_safety],
      ['Pusat Bantuan', Icons.support_agent],
    ];

    return Scaffold(
      body: ModernPage(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            backButton(context, 'Layanan Lainnya'),
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              physics: const NeverScrollableScrollPhysics(),
              children: layanan.map((item) {
                return CardBox(
                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('${item[0]} berhasil dipilih')),
                    );
                  },
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(item[1] as IconData, size: 40, color: AppColor.blue),
                      const SizedBox(height: 10),
                      Text(
                        item[0].toString(),
                        textAlign: TextAlign.center,
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }
}

Widget backButton(BuildContext context, String title) {
  return Padding(
    padding: const EdgeInsets.only(bottom: 18),
    child: Row(
      children: [
        IconButton.filledTonal(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.arrow_back),
        ),
        const SizedBox(width: 10),
        Text(
          title,
          style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w900),
        ),
      ],
    ),
  );
}

Widget counter(
  String label,
  int value,
  VoidCallback kurang,
  VoidCallback tambah,
) {
  return Padding(
    padding: const EdgeInsets.only(top: 12),
    child: Row(
      children: [
        Expanded(
          child: Text(
            '$label: $value',
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
        ),
        IconButton.filledTonal(
          onPressed: kurang,
          icon: const Icon(Icons.remove),
        ),
        const SizedBox(width: 8),
        IconButton.filled(
          onPressed: tambah,
          icon: const Icon(Icons.add),
        ),
      ],
    ),
  );
}