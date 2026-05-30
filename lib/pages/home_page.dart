import 'package:flutter/material.dart';
import 'fitur_reservasi.dart';
import 'fitur_manggil.dart';
import 'profile_page.dart';



class HomePage extends StatefulWidget {
  final String nama;

  const HomePage({
    super.key,
    required this.nama,
  });

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int currentIndex = 0;
  List<Map<String, String>> daftarJadwal = [];

  // FIX: Menggunakan async/await untuk menangkap data yang di-pop dari KendalaPage
  void _pindahKeKendalaPage(String jenis) async {
    final hasilBookingDariKendala = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => KendalaPage(kendaraan: jenis),
      ),
    );

    // Jika ada data yang dikembalikan, masukkan ke dalam list jadwal
    if (hasilBookingDariKendala != null && hasilBookingDariKendala is Map<String, String>) {
      setState(() {
        daftarJadwal.add(hasilBookingDariKendala);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  minHeight: constraints.maxHeight,
                ),
                child: IntrinsicHeight(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // --- 1. HEADER PROFILE ---
                        Row(
                          children: [
                            const CircleAvatar(
                              radius: 22,
                              backgroundColor: Colors.deepPurpleAccent,
                              child: Icon(Icons.person, color: Colors.white),
                            ),
                            const SizedBox(width: 12),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                             children: [
  const Text(
    "Hallo!",
    style: TextStyle(
      fontSize: 14,
      color: Colors.black54,
    ),
  ),

  Text(
    widget.nama,
    style: const TextStyle(
      fontSize: 22,
      fontWeight: FontWeight.bold,
    ),
  ),
],
                            ),
                          ],
                        ),
                        const SizedBox(height: 28),

                        // --- 2. TEKS UTAMA ---
                        const Text(
                          "SERVISYOK",
                          style: TextStyle(fontSize: 34, fontWeight: FontWeight.bold, color: Colors.red, letterSpacing: 0.5),
                        ),
                        const SizedBox(height: 6),
                        const Text(
                          "Servis kendaraan tanpa ribet. Booking mekanik langsung dari rumah.",
                          style: TextStyle(fontSize: 16, color: Colors.black54, height: 1.4),
                        ),
                        const SizedBox(height: 28),

                        // --- 3. SECTION JADWAL MENDATANG ---
                        const Text(
                          "Jadwal Mendatang",
                          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black87),
                        ),
                        const SizedBox(height: 12),
                        
                        daftarJadwal.isEmpty
                            ? Container(
                                width: double.infinity,
                                padding: const EdgeInsets.all(24),
                                decoration: BoxDecoration(
                                  color: Colors.grey.shade50,
                                  borderRadius: BorderRadius.circular(16),
                                  border: Border.all(color: Colors.grey.shade200),
                                ),
                                child: const Center(
                                  child: Text(
                                    "Belum ada jadwal pemesanan aktif.",
                                    style: TextStyle(color: Colors.black38, fontSize: 14, fontWeight: FontWeight.w500),
                                  ),
                                ),
                              )
                            : SizedBox(
                                height: 140,
                                child: ListView.builder(
                                  scrollDirection: Axis.horizontal,
                                  physics: const BouncingScrollPhysics(),
                                  itemCount: daftarJadwal.length,
                                  itemBuilder: (context, index) {
                                    final item = daftarJadwal[index];
                                    return Padding(
                                      padding: const EdgeInsets.only(right: 16.0),
                                      child: GestureDetector(
  onTap: () {

    if(item["type"] == "reservasi"){

      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => DetailReservasiHistory(
            data: item,
          ),
        ),
      );

    }else{

      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => DetailMekanikHistory(
            data: item,
          ),
        ),
      );

    }

  },

  child: jadwalCard(
    title: item["title"]!,
    subtitle: item["subtitle"]!,
    statusText: item["status"]!,
  ),
),
                                    );
                                  },
                                ),
                              ),
                        
                        const SizedBox(height: 28),
                        
                        // --- 4. BANNER INFO PROMO ---
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                          decoration: BoxDecoration(
                            color: Colors.amber.shade50,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: Colors.amber.shade200),
                          ),
                          child: Row(
                            children: [
                              Icon(Icons.discount_rounded, color: Colors.amber.shade800, size: 20),
                              const SizedBox(width: 10),
                              const Expanded(
                                child: Text(
                                  "Mager ke bengkel? Panggil mekanik ke rumah GRATIS biaya kunjung minggu ini!",
                                  style: TextStyle(fontSize: 12, color: Colors.black87, fontWeight: FontWeight.w500),
                                ),
                              ),
                            ],
                          ),
                        ),

                        const Spacer(), 
                        const SizedBox(height: 24),

                        // --- 5. SECTION PILIH KENDARAAN ---
                        const Text(
                          "Pilih Jenis Kendaraan",
                          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black87),
                        ),
                        const SizedBox(height: 12),
                        
                        premiumVehicleCard(
                          icon: Icons.directions_car_rounded,
                          title: "Servis Mobil",
                          desc: "Perbaikan berkala & pengecekan mesin mobil",
                          onTap: () => _pindahKeKendalaPage("Mobil"), 
                        ),
                        
                        const SizedBox(height: 12),
                        
                        premiumVehicleCard(
                          icon: Icons.motorcycle_rounded,
                          title: "Servis Motor",
                          desc: "Ganti oli, tune up, & servis mesin motor",
                          onTap: () => _pindahKeKendalaPage("Motor"), 
                        ),
                        
                        const SizedBox(height: 8),
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),

      bottomNavigationBar: BottomNavigationBar(
  currentIndex: currentIndex,
  selectedItemColor: Colors.red,

  onTap: (index) {

    setState(() {
      currentIndex = index;
    });

    if (index == 2) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => ProfilePage(
            nama: widget.nama,
          ),
        ),
      );
    }

  },

  items: const [

    BottomNavigationBarItem(
      icon: Icon(Icons.home_outlined),
      label: "Home",
    ),

    BottomNavigationBarItem(
      icon: Icon(Icons.history),
      label: "History",
    ),

    BottomNavigationBarItem(
      icon: Icon(Icons.person_outline),
      label: "Profile",
    ),

  ],
),
    );
  }

  Widget premiumVehicleCard({
    required IconData icon,
    required String title,
    required String desc,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(18),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: Colors.grey.shade200, width: 1),
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 8, offset: const Offset(0, 4))],
        ),
        child: Row(
          children: [
            Container(
              width: 54,
              height: 54,
              decoration: BoxDecoration(color: Colors.red.shade50, borderRadius: BorderRadius.circular(14)),
              child: Icon(icon, size: 30, color: Colors.red),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.black87)),
                  const SizedBox(height: 4),
                  Text(desc, style: const TextStyle(fontSize: 12, color: Colors.grey, height: 1.3)),
                ],
              ),
            ),
            Icon(Icons.arrow_forward_ios_rounded, size: 16, color: Colors.grey.shade400),
          ],
        ),
      ),
    );
  }

  Widget jadwalCard({
    required String title,
    required String subtitle,
    required String statusText,
  }) {
    return Container(
      width: 280,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.grey.withOpacity(0.08), blurRadius: 10, offset: const Offset(0, 4))],
      ),
      child: Row(
        children: [
          Container(
            width: 75,
            height: 110,
            decoration: BoxDecoration(color: Colors.red.shade50, borderRadius: BorderRadius.circular(12)),
            child: const Icon(Icons.build_rounded, color: Colors.red, size: 30),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(title, maxLines: 2, overflow: TextOverflow.ellipsis, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                const SizedBox(height: 4),
                Text(subtitle, style: const TextStyle(color: Colors.grey, fontSize: 12)),
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  decoration: BoxDecoration(color: Colors.red, borderRadius: BorderRadius.circular(20)),
                  child: Text(statusText, style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.w600)),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// --- HALAMAN KEDUA (KENDALA) ---
class KendalaPage extends StatelessWidget {
  final String kendaraan;
  const KendalaPage({super.key, required this.kendaraan});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfffafafa),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: const BackButton(color: Colors.black),
      ),
      body: Padding(
        padding: const EdgeInsets.all(25),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Apa kendala\n$kendaraan-mu?", style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold)),
            const SizedBox(height: 50),
            
            // FIX: Mengembalikan data hasil booking berantai menggunakan Navigator.pop
            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => FiturManggilPage(kendaraan: kendaraan),
                  ),
                ).then((hasilBooking) {
                  if (hasilBooking != null) {
                    // Kirim hasilBooking langsung kembali ke HomePage saat KendalaPage ditutup
                    Navigator.pop(context, hasilBooking); 
                  }
                });
              },
              child: pilihanButton("Panggil Mekanik"),
            ),
            const SizedBox(height: 20),
            
GestureDetector(
  onTap: () {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const ReservasiBengkelPage(),
      ),
    ).then((hasilBooking) {

      if (hasilBooking != null) {
        Navigator.pop(context, hasilBooking);
      }

    });
  },
  child: pilihanButton("Reservasi Bengkel"),
),
          ],
        ),
      ),
    );
  }

  Widget pilihanButton(String text) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 20),
      decoration: BoxDecoration(border: Border.all(color: Colors.black26), borderRadius: BorderRadius.circular(15)),
      child: Center(child: Text(text, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w500))),
    );
  }
}

class DetailReservasiHistory extends StatelessWidget {
  final Map<String,String> data;

  const DetailReservasiHistory({
    super.key,
    required this.data,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Detail Reservasi"),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment:
              CrossAxisAlignment.start,
          children: [

            Text(
              data["title"] ?? "",
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            Text(
              "Tanggal : ${data["tanggal"]}",
            ),

            Text(
              "Jam : ${data["jam"]}",
            ),

            Text(
              "Kendaraan : ${data["kendaraan"]}",
            ),

            Text(
              "Keluhan : ${data["keluhan"]}",
            ),

          ],
        ),
      ),
    );
  }
}

class DetailMekanikHistory extends StatelessWidget {

  final Map<String,String> data;

  const DetailMekanikHistory({
    super.key,
    required this.data,
  });

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Detail Mekanik",
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment:
              CrossAxisAlignment.start,
          children: [

            Text(
              data["title"] ?? "",
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            Text(
              "Nama : ${data["nama"]}",
            ),

            Text(
              "Telepon : ${data["telepon"]}",
            ),

            Text(
              "Lokasi : ${data["lokasi"]}",
            ),

            Text(
              "Keluhan : ${data["keluhan"]}",
            ),

          ],
        ),
      ),
    );
  }
}