import 'package:flutter/material.dart';

class DetailMateriPage extends StatelessWidget {
  final String pertemuan;
  const DetailMateriPage({super.key, required this.pertemuan});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text("Materi Pertemuan $pertemuan"),
        elevation: 0,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(25),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFF4A89F0).withOpacity(0.05),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: const Color(0xFF4A89F0).withOpacity(0.1)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Row(
                    children: [
                      Icon(Icons.menu_book_rounded, color: Color(0xFF4A89F0)),
                      SizedBox(width: 10),
                      Text("Ringkasan Materi", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                    ],
                  ),
                  const SizedBox(height: 15),
                  Text(
                    _getTheory(pertemuan),
                    style: const TextStyle(fontSize: 15, height: 1.6, color: Colors.black87),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 30),
            const Text("Poin Utama:", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            const SizedBox(height: 10),
            _buildPoint("Memahami konsep dasar Mobile Programming."),
            _buildPoint("Implementasi Widget dalam ekosistem Flutter."),
            _buildPoint("Best practice pengembangan UI/UX di Android."),
          ],
        ),
      ),
    );
  }

  Widget _buildPoint(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          const Icon(Icons.check_circle, color: Colors.green, size: 18),
          const SizedBox(width: 10),
          Expanded(child: Text(text, style: const TextStyle(color: Colors.black54))),
        ],
      ),
    );
  }

  String _getTheory(String p) {
    switch (p) {
      case "1": return "Membahas sejarah Android, arsitektur sistem operasi, dan instalasi Flutter SDK untuk memulai project pertama.";
      case "2": return "Mempelajari hirarki widget, penggunaan Container, Row, Column, serta berbagai jenis Button untuk interaksi user.";
      case "3": return "Fokus pada perpindahan halaman menggunakan Navigator (Intent) dan pengiriman data antar screen.";
      case "4": return "Implementasi feedback pengguna melalui Toast (pesan singkat) dan Alert Dialog untuk konfirmasi tindakan penting.";
      case "5": return "Cara menampilkan data dalam jumlah banyak secara efisien menggunakan ListView.builder dan optimasi memory.";
      default: return "Materi belum tersedia.";
    }
  }
}