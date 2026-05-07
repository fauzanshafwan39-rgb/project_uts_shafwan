import 'package:flutter/material.dart';

class FormPertemuanPage extends StatefulWidget {
  final int pertemuanKe;
  final Function(Map<String, String>) onSave;
  const FormPertemuanPage({super.key, required this.pertemuanKe, required this.onSave});

  @override
  State<FormPertemuanPage> createState() => _FormPertemuanPageState();
}

class _FormPertemuanPageState extends State<FormPertemuanPage> {
  final _namaController = TextEditingController();
  final _nimController = TextEditingController();
  final _hobiController = TextEditingController();

  void _submitData() {
    if (_namaController.text.isEmpty || _nimController.text.isEmpty) return;

    // Kirim data ke Main melalui Callback
    widget.onSave({
      'nama': _namaController.text,
      'nim': _nimController.text,
      'hobi': _hobiController.text,
    });

    // Tampilkan Modal Berhasil Estetik
    _showSuccessModal();
  }

  void _showSuccessModal() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
        ),
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const CircleAvatar(
              radius: 35,
              backgroundColor: Colors.green,
              child: Icon(Icons.check, color: Colors.white, size: 45),
            ),
            const SizedBox(height: 20),
            const Text("Data Berhasil Disimpan", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            const Text("Informasi profil Anda telah diperbarui secara otomatis.", textAlign: TextAlign.center),
            const SizedBox(height: 32),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pop(context); // Tutup Modal
                  Navigator.pop(context); // Kembali ke Dashboard
                },
                child: const Text("SELESAI"),
              ),
            )
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Form Materi ${widget.pertemuanKe}")),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            TextField(controller: _namaController, decoration: const InputDecoration(labelText: "Nama Lengkap")),
            const SizedBox(height: 16),
            TextField(controller: _nimController, decoration: const InputDecoration(labelText: "NIM"), keyboardType: TextInputType.number),
            const SizedBox(height: 16),
            TextField(controller: _hobiController, decoration: const InputDecoration(labelText: "Hobi")),
            const SizedBox(height: 40),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(onPressed: _submitData, child: const Text("UPDATE PROFILE")),
            ),
          ],
        ),
      ),
    );
  }
}