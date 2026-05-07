import 'package:flutter/material.dart';

class FormPertemuan6Page extends StatefulWidget {
  final Function(Map<String, String>) onSave;
  final Map<String, String> currentData;
  const FormPertemuan6Page({super.key, required this.onSave, required this.currentData});

  @override
  State<FormPertemuan6Page> createState() => _FormPertemuan6PageState();
}

class _FormPertemuan6PageState extends State<FormPertemuan6Page> {
  late TextEditingController _nama, _lokasi, _email, _hp, _tentang;
  
  // Data Keahlian (Warna Biru) - Diperbanyak
  final Map<String, bool> _skills = {
    'Flutter': false, 'Laravel': false, 'Python': false, 'Figma': false,
    'UI/UX Design': false, 'Database SQL': false, 'Web Scraping': false,
    'Data Cleaning': false, 'AI Prompting': false, 'Cloud Computing': false,
    'Cyber Security': false, 'Git & GitHub': false,
  };

  // Data Hobi (Warna Hijau/Teal) - Diperbanyak
  final Map<String, bool> _hobbies = {
    'Mendaki Gunung': false, 'Valorant': false, 'Futsal': false, 
    'Gaming': false, 'Traveling': false, 'Fotografi': false, 
    'Koding': false, 'Musik': false, 'Nonton Film': false,
    'Bulu Tangkis': false, 'Renang': false,
  };

  @override
  void initState() {
    super.initState();
    // Inisialisasi controller dengan data yang sudah ada
    _nama = TextEditingController(text: widget.currentData['nama']);
    _lokasi = TextEditingController(text: widget.currentData['lokasi']);
    _email = TextEditingController(text: widget.currentData['email']);
    _hp = TextEditingController(text: widget.currentData['hp']);
    _tentang = TextEditingController(text: widget.currentData['tentang']);
    
    // Memuat ulang pilihan yang sebelumnya disimpan
    if (widget.currentData['skills'] != null) {
      for (var s in widget.currentData['skills']!.split(', ')) {
        if (_skills.containsKey(s)) _skills[s] = true;
      }
    }
    if (widget.currentData['hobi'] != null) {
      for (var h in widget.currentData['hobi']!.split(', ')) {
        if (_hobbies.containsKey(h)) _hobbies[h] = true;
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(title: const Text("Data Identitas"), centerTitle: true),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(20),
              children: [
                _buildField(Icons.person_outline, "Nama Lengkap", _nama),
                _buildField(Icons.map_outlined, "Lokasi", _lokasi),
                _buildField(Icons.email_outlined, "Email", _email),
                _buildField(Icons.phone_android_outlined, "Nomor HP", _hp),
                _buildField(Icons.info_outline, "Tentang Saya", _tentang, lines: 2),
                
                const SizedBox(height: 20),
                const Text("Keahlian (Skills):", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                const SizedBox(height: 10),
                // Desain Chips Warna Biru
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: _skills.keys.map((s) => FilterChip(
                    label: Text(s),
                    selected: _skills[s]!,
                    onSelected: (v) => setState(() => _skills[s] = v),
                    selectedColor: const Color(0xFF4A89F0).withOpacity(0.2),
                    checkmarkColor: const Color(0xFF4A89F0),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  )).toList(),
                ),

                const SizedBox(height: 25),
                const Text("Hobi (Personal):", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                const SizedBox(height: 10),
                // Desain Chips Warna Hijau/Teal untuk membedakan
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: _hobbies.keys.map((h) => FilterChip(
                    label: Text(h),
                    selected: _hobbies[h]!,
                    onSelected: (v) => setState(() => _hobbies[h] = v),
                    selectedColor: Colors.teal.withOpacity(0.2),
                    checkmarkColor: Colors.teal,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  )).toList(),
                ),
                const SizedBox(height: 30),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: SizedBox(
              width: double.infinity, height: 55,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF4A89F0), 
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15))
                ),
                onPressed: () {
                  String skillRes = _skills.entries.where((e) => e.value).map((e) => e.key).join(", ");
                  String hobiRes = _hobbies.entries.where((e) => e.value).map((e) => e.key).join(", ");
                  
                  widget.onSave({
                    'nama': _nama.text, 'lokasi': _lokasi.text, 'email': _email.text,
                    'hp': _hp.text, 'tentang': _tentang.text, 
                    'skills': skillRes, 'hobi': hobiRes
                  });
                  
                  // Feedback SnackBar (Toast) Materi P4
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Data Berhasil Disimpan!"), backgroundColor: Colors.green),
                  );
                  Navigator.pop(context);
                },
                child: const Text("Simpan Data Profil", style: TextStyle(fontWeight: FontWeight.bold)),
              ),
            ),
          )
        ],
      ),
    );
  }

  Widget _buildField(IconData i, String l, TextEditingController c, {int lines = 1}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(color: const Color(0xFFF0F4FD), borderRadius: BorderRadius.circular(12)),
      child: TextField(
        controller: c, maxLines: lines,
        decoration: InputDecoration(
          prefixIcon: Icon(i, color: const Color(0xFF4A89F0)), 
          hintText: l, border: InputBorder.none, 
          contentPadding: const EdgeInsets.all(15)
        ),
      ),
    );
  }
}