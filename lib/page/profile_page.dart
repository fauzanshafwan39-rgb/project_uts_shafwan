import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  final Map<String, String>? userData;
  const ProfilePage({super.key, this.userData});

  @override
  Widget build(BuildContext context) {
    // Tampilan jika data belum diisi
    if (userData == null || userData!.isEmpty) {
      return const Center(
        child: Text("Data belum diisi.\nLengkapi data terlebih dahulu.", textAlign: TextAlign.center),
      );
    }

    final data = userData!;
    
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // --- HEADER: COVER & PHOTO ---
            Stack(
              alignment: Alignment.center,
              clipBehavior: Clip.none,
              children: [
                // Container Cover dibuat Full Width
                Container(
                  height: 200, // Menambah sedikit tinggi agar lebih proporsional
                  width: double.infinity,
                  decoration: const BoxDecoration(
                    color: Color(0xFFE8EAF6),
                  ),
                  child: Image.asset(
                    'assets/cover.jpeg', 
                    fit: BoxFit.cover, // MENGUBAH MENJADI COVER AGAR PENUH
                  ),
                ),
                // Foto Profil (Avatar)
                Positioned(
                  top: 150, // Menyesuaikan posisi agar tetap di tengah garis bawah cover
                  child: Container(
                    padding: const EdgeInsets.all(5),
                    decoration: const BoxDecoration(
                      color: Colors.white, 
                      shape: BoxShape.circle
                    ),
                    child: CircleAvatar(
                      radius: 65, 
                      backgroundImage: const AssetImage('assets/profile.jpeg'),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 80),

            // NAMA & LOKASI
            Text(
              (data['nama'] ?? "shafwan fauzan").toLowerCase(), 
              style: const TextStyle(
                fontSize: 26, 
                fontWeight: FontWeight.bold, 
                color: Color(0xFF1A237E)
              ),
            ),
            const SizedBox(height: 5),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.location_on, size: 16, color: Colors.grey),
                Text(
                  " ${data['lokasi'] ?? 'Pasanggrahan'}".toLowerCase(), 
                  style: const TextStyle(color: Colors.grey)
                ),
              ],
            ),
            const SizedBox(height: 30),

            // STATS CARD (PROJECT & FOLLOWERS)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                children: [
                  _buildStatCard("9999", "Project", const Color(0xFFFFF3E0), Colors.orange),
                  const SizedBox(width: 15),
                  _buildStatCard("9999", "Followers", const Color(0xFFE3F2FD), const Color(0xFF4A89F0)),
                ],
              ),
            ),
            const SizedBox(height: 25),

            // INFORMASI DETAIL (EXPANSION TILE)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(15),
                  border: Border.all(color: Colors.grey.shade200),
                ),
                child: ExpansionTile(
                  leading: const Icon(Icons.info_outline, color: Color(0xFF4A89F0)),
                  title: const Text(
                    "Informasi Detail", 
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)
                  ),
                  childrenPadding: const EdgeInsets.all(15),
                  expandedCrossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _detailItem(Icons.badge_outlined, "NIM", data['nim'] ?? "_"),
                    _detailItem(Icons.work_outline, "Jenis Kelamin", data['jenis_kelamin'] ?? "-"),
                    _detailItem(Icons.psychology_outlined, "Pekerjaan", data['pekerjaan'] ?? "_"),
                    _detailItem(Icons.school_outlined, "Kelas", data['kelas'] ?? "-"),
                    _detailItem(Icons.email_outlined, "Email", data['email'] ?? "-"),
                    _detailItem(Icons.phone_android_outlined, "Nomor HP", data['hp'] ?? "-"),
                    _detailItem(Icons.star_outline, "Skills", data['skills'] ?? "-"),
                    _detailItem(Icons.terrain_outlined, "Hobi", data['hobi'] ?? "-"), 
                    _detailItem(Icons.description_outlined, "Tentang", data['tentang'] ?? "-"),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  // Widget pendukung untuk kartu statistik
  Widget _buildStatCard(String val, String label, Color bg, Color textCol) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 20),
        decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(20)),
        child: Column(
          children: [
            Text(val, style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: textCol)),
            Text(label, style: const TextStyle(color: Colors.grey, fontSize: 13)),
          ],
        ),
      ),
    );
  }

  // Widget pendukung untuk item di dalam ExpansionTile
  Widget _detailItem(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 20, color: const Color(0xFF4A89F0)),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: const TextStyle(fontSize: 11, color: Colors.grey)),
                Text(value, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}