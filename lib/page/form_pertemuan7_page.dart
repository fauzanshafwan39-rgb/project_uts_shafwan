import 'package:flutter/material.dart';

class FormPertemuan7Page extends StatefulWidget {
  final Function(Map<String, String>) onSave;
  final Map<String, String> currentData;
  
  const FormPertemuan7Page({
    super.key, 
    required this.onSave, 
    required this.currentData
  });

  @override
  State<FormPertemuan7Page> createState() => _FormPertemuan7PageState();
}

class _FormPertemuan7PageState extends State<FormPertemuan7Page> {
  // Controller untuk input yang ditulis sendiri
  late TextEditingController _nim, _profesi, _kelasController;
  
  // State untuk Radio Button (Materi Pertemuan 7)
  String _jenisKelamin = "Laki-laki";
  String _pekerjaan = "Mahasiswa";

  @override
  void initState() {
    super.initState();
    // Inisialisasi controller dengan data lama agar tidak hilang saat refresh halaman
    _nim = TextEditingController(text: widget.currentData['nim']);
    _profesi = TextEditingController(text: widget.currentData['profesi']);
    _kelasController = TextEditingController(text: widget.currentData['kelas']); // Tambahan Kelas Manual
    
    // Sinkronisasi data Radio Button dari memory
    if (widget.currentData['jenis_kelamin'] != null) {
      _jenisKelamin = widget.currentData['jenis_kelamin']!;
    }
    if (widget.currentData['pekerjaan'] != null) {
      _pekerjaan = widget.currentData['pekerjaan']!;
    }
  }

  // Fungsi Konfirmasi (Materi Pertemuan 4: Alert Dialog)
  void _showConfirmDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text("Simpan Data?"),
        content: const Text("Pastikan data akademik dan identitas Anda sudah benar."),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context), 
            child: const Text("Batal", style: TextStyle(color: Colors.grey))
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF4A89F0),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
            ),
            onPressed: () {
              // Mengirimkan semua data (termasuk kelas manual) ke fungsi onSave
              widget.onSave({
                'nim': _nim.text,
                'profesi': _profesi.text,
                'kelas': _kelasController.text, // Data Kelas Manual
                'jenis_kelamin': _jenisKelamin,
                'pekerjaan': _pekerjaan,
              });
              Navigator.pop(context); // Tutup Dialog
              Navigator.pop(context); // Kembali ke Beranda
            },
            child: const Text("Ya, Simpan", style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text("Data Akademik"),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(24),
              children: [
                // Input Manual
                _buildField(Icons.badge_outlined, "NIM Mahasiswa", _nim),
                _buildField(Icons.school_outlined, "Kelas", _kelasController),
                _buildField(Icons.work_outline, "Keahlian Utama", _profesi),
                
                const SizedBox(height: 25),
                const Text("Jenis Kelamin :", 
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                const SizedBox(height: 10),
                _buildRadioTile("Laki-laki", _jenisKelamin, (val) {
                  setState(() => _jenisKelamin = val!);
                }),
                _buildRadioTile("Perempuan", _jenisKelamin, (val) {
                  setState(() => _jenisKelamin = val!);
                }),

                const SizedBox(height: 25),
                const Text("Pekerjaan saat ini:", 
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                const SizedBox(height: 10),
                _buildRadioTile("Mahasiswa", _pekerjaan, (val) {
                  setState(() => _pekerjaan = val!);
                }),
                _buildRadioTile("Karyawan", _pekerjaan, (val) {
                  setState(() => _pekerjaan = val!);
                }),
                _buildRadioTile("Freelance", _pekerjaan, (val) {
                  setState(() => _pekerjaan = val!);
                }),
                _buildRadioTile("Pengusaha", _pekerjaan, (val) {
                  setState(() => _pekerjaan = val!);
                }),
                const SizedBox(height: 30),
              ],
            ),
          ),
          
          // Tombol Simpan
          Padding(
            padding: const EdgeInsets.all(24),
            child: SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF4A89F0),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                  elevation: 0,
                ),
                onPressed: _showConfirmDialog,
                child: const Text(
                  "Simpan Data Akademik", 
                  style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Widget Helper untuk Input Field (Tetap Senada dengan P6)
  Widget _buildField(IconData icon, String label, TextEditingController ctrl) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: const Color(0xFFF0F4FD),
        borderRadius: BorderRadius.circular(15),
      ),
      child: TextField(
        controller: ctrl,
        decoration: InputDecoration(
          prefixIcon: Icon(icon, color: const Color(0xFF4A89F0), size: 22),
          hintText: label,
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(vertical: 18, horizontal: 15),
        ),
      ),
    );
  }

  // Widget Helper untuk Radio Button agar tampil modern
  Widget _buildRadioTile(String title, String groupValue, Function(String?) onChanged) {
    bool isSelected = title == groupValue;
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        color: isSelected ? const Color(0xFF4A89F0).withOpacity(0.05) : Colors.transparent,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isSelected ? const Color(0xFF4A89F0) : Colors.grey.shade200,
          width: isSelected ? 1.5 : 1,
        ),
      ),
      child: RadioListTile<String>(
        title: Text(title, 
          style: TextStyle(
            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
            color: isSelected ? const Color(0xFF4A89F0) : Colors.black87,
          )
        ),
        value: title,
        groupValue: groupValue,
        onChanged: onChanged,
        activeColor: const Color(0xFF4A89F0),
        controlAffinity: ListTileControlAffinity.trailing,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16),
      ),
    );
  }
}