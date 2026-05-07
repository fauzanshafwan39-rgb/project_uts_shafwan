import 'package:flutter/material.dart';
import 'detail_materi_page.dart';
import 'form_pertemuan6_page.dart';
import 'form_pertemuan7_page.dart';

class DashboardPage extends StatelessWidget {
  final Function(Map<String, String>) onDataSaved;
  final Map<String, String> currentData;

  const DashboardPage({super.key, required this.onDataSaved, required this.currentData});

  @override
  Widget build(BuildContext context) {
    // Data Materi dengan Ikon dan Warna yang lebih variatif
    final List<Map<String, dynamic>> materi = [
      {"no": "1", "judul": "Pengenalan Android", "sub": "Arsitektur & Setup", "icon": Icons.android_rounded, "color": Colors.green},
      {"no": "2", "judul": "Widget & Button", "sub": "Komponen UI Dasar", "icon": Icons.ads_click_rounded, "color": Colors.orange},
      {"no": "3", "judul": "Activity & Intent", "sub": "Navigasi Antar Halaman", "icon": Icons.alt_route_rounded, "color": Colors.purple},
      {"no": "4", "judul": "Toast & Alert", "sub": "User Feedback", "icon": Icons.notification_important_rounded, "color": Colors.redAccent},
      {"no": "5", "judul": "ListView", "sub": "Daftar Dinamis", "icon": Icons.view_list_rounded, "color": Colors.blue},
      {"no": "6", "judul": "Form Identitas", "sub": "Materi Checkbox", "icon": Icons.assignment_ind_rounded, "color": Colors.teal},
      {"no": "7", "judul": "Form Akademik", "sub": "Materi Radio Button", "icon": Icons.school_rounded, "color": Colors.indigo},
    ];

    // Logika Nama Sesuai Permintaan (Hanya muncul jika diisi)
    String displayName = (currentData['nama'] != null && currentData['nama']!.isNotEmpty) 
        ? currentData['nama']! 
        : "";

    return Scaffold(
      backgroundColor: const Color(0xFFF0F2F5), // Background abu-abu sangat muda
      body: CustomScrollView(
        slivers: [
          // HEADER DENGAN GRADASI DAN DESIGN MELENGKUNG
          SliverAppBar(
            expandedHeight: 220,
            pinned: true,
            elevation: 0,
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [Color(0xFF4A89F0), Color(0xFF6366F1)],
                  ),
                ),
                child: Stack(
                  children: [
                    // Aksen Dekorasi Lingkaran
                    Positioned(
                      top: -50,
                      right: -50,
                      child: CircleAvatar(radius: 100, backgroundColor: Colors.white.withOpacity(0.1)),
                    ),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(25, 100, 25, 0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            displayName.isEmpty ? "Halo!" : "Halo, $displayName!",
                            style: const TextStyle(
                              color: Colors.white, 
                              fontSize: 28, 
                              fontWeight: FontWeight.bold,
                              letterSpacing: 1.2,
                            ),
                          ),
                          const SizedBox(height: 10),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.2),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: const Text(
                              "7 Materi Tersedia",
                              style: TextStyle(color: Colors.white, fontSize: 12),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // LIST MATERI DENGAN KARTU MODERN
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 25, 20, 20),
            sliver: SliverList(
              delegate: SliverChildBuilderDelegate((context, index) {
                final item = materi[index];
                return Container(
                  margin: const EdgeInsets.only(bottom: 18),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(22),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.04),
                        blurRadius: 15,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  child: Material(
                    color: Colors.transparent,
                    child: InkWell(
                      borderRadius: BorderRadius.circular(22),
                      onTap: () {
                        if (item['no'] == "6") {
                          Navigator.push(context, MaterialPageRoute(
                            builder: (context) => FormPertemuan6Page(onSave: onDataSaved, currentData: currentData)
                          ));
                        } else if (item['no'] == "7") {
                          Navigator.push(context, MaterialPageRoute(
                            builder: (context) => FormPertemuan7Page(onSave: onDataSaved, currentData: currentData)
                          ));
                        } else {
                          Navigator.push(context, MaterialPageRoute(
                            builder: (context) => DetailMateriPage(pertemuan: item['no'])
                          ));
                        }
                      },
                      child: Padding(
                        padding: const EdgeInsets.all(18),
                        child: Row(
                          children: [
                            // Ikon dengan Container Glossy
                            Container(
                              width: 55,
                              height: 55,
                              decoration: BoxDecoration(
                                color: item['color'].withOpacity(0.12),
                                borderRadius: BorderRadius.circular(16),
                              ),
                              child: Icon(item['icon'], color: item['color'], size: 28),
                            ),
                            const SizedBox(width: 18),
                            // Teks Deskripsi
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "Pertemuan ${item['no']}",
                                    style: TextStyle(
                                      color: item['color'], 
                                      fontSize: 11, 
                                      fontWeight: FontWeight.w800,
                                      letterSpacing: 1,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    item['judul'],
                                    style: const TextStyle(
                                      fontSize: 16, 
                                      fontWeight: FontWeight.bold,
                                      color: Color(0xFF1E293B),
                                    ),
                                  ),
                                  Text(
                                    item['sub'],
                                    style: TextStyle(
                                      fontSize: 13, 
                                      color: Colors.grey.shade600,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const Icon(Icons.arrow_forward_ios_rounded, size: 16, color: Color(0xFFCBD5E1)),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              }, childCount: materi.length),
            ),
          )
        ],
      ),
    );
  }
}