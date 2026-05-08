import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  final Map<String, String>? userData;
  const ProfilePage({super.key, this.userData});

  @override
  Widget build(BuildContext context) {
    if (userData == null || userData!.isEmpty) {
      return const Center(
        child: Text("Data belum diisi.\nLengkapi data terlebih dahulu.", textAlign: TextAlign.center),
      );
    }

    final data = userData!;
    
    return Scaffold(
      backgroundColor: const Color(0xFFF1F5F9), // Warna background lebih soft
      body: SingleChildScrollView(
        child: Column(
          children: [
            // --- HEADER: COVER & PHOTO ---
            Stack(
              alignment: Alignment.center,
              clipBehavior: Clip.none,
              children: [
                Container(
                  height: 220, // Sedikit lebih tinggi
                  width: double.infinity,
                  decoration: const BoxDecoration(
                    color: Color(0xFF1A237E),
                    borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(30),
                      bottomRight: Radius.circular(30),
                    ),
                  ),
                  child: ClipRRect(
                    borderRadius: const BorderRadius.only(
                      bottomLeft: Radius.circular(30),
                      bottomRight: Radius.circular(30),
                    ),
                    child: Image.asset(
                      'assets/cover.jpeg', 
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                // Foto Profil dengan Shadow
                Positioned(
                  top: 150, 
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      color: Colors.white, 
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.1),
                          blurRadius: 20,
                          offset: const Offset(0, 10),
                        )
                      ],
                    ),
                    child: const CircleAvatar(
                      radius: 65, 
                      backgroundImage: AssetImage('assets/profile.jpeg'),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 75),

            // NAMA & LOKASI
            Text(
              (data['nama'] ?? "shafwan fauzan").toUpperCase(), // Upper case untuk kesan profesional
              style: const TextStyle(
                fontSize: 22, 
                fontWeight: FontWeight.w900, 
                letterSpacing: 1.2,
                color: Color(0xFF1E293B)
              ),
            ),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.location_on_rounded, size: 14, color: Color(0xFF4A89F0)),
                  const SizedBox(width: 4),
                  Text(
                    "${data['lokasi'] ?? 'Pasanggrahan'}", 
                    style: const TextStyle(color: Colors.blueGrey, fontWeight: FontWeight.w500, fontSize: 13)
                  ),
                ],
              ),
            ),
            const SizedBox(height: 30),

            // STATS CARD
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 25),
              child: Row(
                children: [
                  _buildStatCard("9,9k", "Project", const Color(0xFF4A89F0)),
                  const SizedBox(width: 15),
                  _buildStatCard("12k", "Followers", const Color(0xFF1E293B)),
                ],
              ),
            ),
            const SizedBox(height: 25),

            // INFORMASI DETAIL (EXPANSION TILE)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 25),
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.03),
                      blurRadius: 15,
                      offset: const Offset(0, 5),
                    )
                  ],
                ),
                child: Theme(
                  data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
                  child: ExpansionTile(
                    iconColor: const Color(0xFF4A89F0),
                    leading: const CircleAvatar(
                      backgroundColor: Color(0xFFEEF2FF),
                      child: Icon(Icons.person_search_rounded, color: Color(0xFF4A89F0), size: 20),
                    ),
                    title: const Text(
                      "Personal Information", 
                      style: TextStyle(fontWeight: FontWeight.w800, fontSize: 15, color: Color(0xFF1E293B))
                    ),
                    childrenPadding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
                    expandedCrossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Divider(height: 1, color: Color(0xFFF1F5F9)),
                      const SizedBox(height: 15),
                      _detailItem(Icons.badge_rounded, "NIM", data['nim'] ?? "_"),
                      _detailItem(Icons.face_rounded, "Jenis Kelamin", data['jenis_kelamin'] ?? "-"),
                      _detailItem(Icons.terminal_rounded, "Pekerjaan", data['pekerjaan'] ?? "_"),
                      _detailItem(Icons.class_rounded, "Kelas", data['kelas'] ?? "-"),
                      _detailItem(Icons.alternate_email_rounded, "Email", data['email'] ?? "-"),
                      _detailItem(Icons.phone_iphone_rounded, "Nomor HP", data['hp'] ?? "-"),
                      _detailItem(Icons.auto_awesome_rounded, "Skills", data['skills'] ?? "-"),
                      _detailItem(Icons.landscape_rounded, "Hobi", data['hobi'] ?? "-"), 
                      _detailItem(Icons.notes_rounded, "Tentang", data['tentang'] ?? "-"),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  // Widget pendukung dengan Gradient Ringan
  Widget _buildStatCard(String val, String label, Color mainColor) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 18),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: Colors.white),
          boxShadow: [
            BoxShadow(
              color: mainColor.withOpacity(0.1),
              blurRadius: 10,
              offset: const Offset(0, 4),
            )
          ],
        ),
        child: Column(
          children: [
            Text(val, style: TextStyle(fontSize: 20, fontWeight: FontWeight.w900, color: mainColor)),
            const SizedBox(height: 2),
            Text(label, style: const TextStyle(color: Colors.blueGrey, fontSize: 12, fontWeight: FontWeight.w500)),
          ],
        ),
      ),
    );
  }

  Widget _detailItem(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: const Color(0xFFF8FAFC),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, size: 18, color: const Color(0xFF64748B)),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: const TextStyle(fontSize: 10, color: Color(0xFF94A3B8), fontWeight: FontWeight.bold, letterSpacing: 0.5)),
                Text(value, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13, color: Color(0xFF334155))),
              ],
            ),
          ),
        ],
      ),
    );
  }
}