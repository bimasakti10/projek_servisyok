import 'package:flutter/material.dart';
import 'dart:async';

class FiturManggilPage extends StatefulWidget {
  final String kendaraan;
  const FiturManggilPage({super.key, required this.kendaraan});

  @override
  State<FiturManggilPage> createState() => _FiturManggilPageState();
}

class _FiturManggilPageState extends State<FiturManggilPage> {
  int _currentStep = 0; 

  final TextEditingController _namaController = TextEditingController();
  final TextEditingController _hpController = TextEditingController();
  final TextEditingController _lokasiController = TextEditingController(); 
  final TextEditingController _namaKendaraanController = TextEditingController();
  final TextEditingController _tipeKendaraanController = TextEditingController(); // FIX: Tambah Controller Tipe
  final TextEditingController _keluhanController = TextEditingController();

  void _mulaiPencarian() {
    setState(() {
      _currentStep = 2; 
    });

    Timer(const Duration(seconds: 3), () {
      if (mounted) {
        setState(() {
          _currentStep = 3; 
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: const BackButton(color: Colors.black),
        title: Text(
          _currentStep < 2 ? "Panggil Mekanik ${widget.kendaraan}" : "",
          style: const TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        actions: [
          if (_currentStep == 3)
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("BATALKAN", style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold)),
            )
        ],
      ),
      body: SafeArea(
        child: AnimatedSwitcher(
          duration: const Duration(milliseconds: 400),
          child: _buildBody(),
        ),
      ),
    );
  }

  Widget _buildBody() {
    switch (_currentStep) {
      case 0:
        return _stepDataDiri();
      case 1:
        return _stepKeterangan();
      case 2:
        return _stepLoading();
      case 3:
        return _stepMekanikDitemukan();
      default:
        return const SizedBox();
    }
  }

  // --- STEP 1: DATA DIRI & LOKASI ---
  Widget _stepDataDiri() {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildProgressIndicator(1, 2),
          const SizedBox(height: 30),
          _inputLabel("Nama"),
          _customTextField("Masukkan Nama Anda", Icons.person_outline, _namaController),
          const SizedBox(height: 20),
          _inputLabel("Nomor Telepon"),
          _customTextField("Contoh: 0882...", Icons.phone_android_outlined, _hpController, keyboardType: TextInputType.phone),
          const SizedBox(height: 20),
          _inputLabel("Lokasi Penjemputan"),
          _customTextField("Masukkan Alamat Lengkap Rumah", Icons.location_on_outlined, _lokasiController), 
          const Spacer(),
          _buildMainButton("Lanjut", () {
            if (_namaController.text.isNotEmpty && _lokasiController.text.isNotEmpty) {
              setState(() => _currentStep = 1);
            } else {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Nama dan Lokasi wajib diisi!")),
              );
            }
          }),
        ],
      ),
    );
  }

  // --- STEP 2: KETERANGAN KENDARAAN ---
  Widget _stepKeterangan() {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildProgressIndicator(2, 2),
          const SizedBox(height: 30),
          const Text("Keterangan Kendaraan", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
          const SizedBox(height: 20),
          _inputLabel("Nama Kendaraan"),
          _customTextField("Contoh: Honda Vario / Toyota Avanza", Icons.directions_car_filled_outlined, _namaKendaraanController),
          const SizedBox(height: 20),
          _inputLabel("Tipe Kendaraan"),
          _customTextField("Contoh: Matic 150cc / Manual", Icons.settings_input_component_outlined, _tipeKendaraanController), // FIX: Menggunakan Controller Tipe
          const SizedBox(height: 20),
          _inputLabel("Keluhan Kendaraan"),
          _customTextField("Ceritakan kendala atau keluhan kendaraanmu...", Icons.edit_note, _keluhanController, maxLines: 3),
          const Spacer(),
          _buildMainButton("Cari Mekanik Sekarang", _mulaiPencarian),
        ],
      ),
    );
  }

  // --- STEP 3: LOADING SCREEN ---
  Widget _stepLoading() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(30),
            decoration: BoxDecoration(color: Colors.red.shade50, shape: BoxShape.circle),
            child: const Icon(Icons.engineering, size: 80, color: Colors.red),
          ),
          const SizedBox(height: 40),
          const CircularProgressIndicator(color: Colors.red),
          const SizedBox(height: 24),
          const Text("Mencari Mekanik Terdekat...", style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500)),
          const SizedBox(height: 8),
          const Text("Mohon tunggu sebentar ya", style: TextStyle(color: Colors.grey)),
        ],
      ),
    );
  }

  // --- STEP 4: MEKANIK DITEMUKAN ---
  Widget _stepMekanikDitemukan() {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        children: [
          const SizedBox(height: 20),
          const Icon(Icons.check_circle, size: 80, color: Colors.green),
          const SizedBox(height: 16),
          const Text("Mekanik Ditemukan!", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
          const SizedBox(height: 40),
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 20)],
              border: Border.all(color: Colors.grey.shade100),
            ),
            child: Column(
              children: [
                const CircleAvatar(
                  radius: 35, 
                  backgroundColor: Colors.amber,
                  child: Icon(Icons.person, color: Colors.white, size: 35),
                ),
                const SizedBox(height: 16),
                const Text("Mas Aji", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                Text("Mekanik Spesialis ${_namaKendaraanController.text}", style: const TextStyle(color: Colors.grey)),
                const Divider(height: 30),
                _mekanikDetailRow(Icons.location_on, _lokasiController.text),
                const SizedBox(height: 12),
                _mekanikDetailRow(Icons.phone, _hpController.text.isNotEmpty ? _hpController.text : "088210481879"),
              ],
            ),
          ),
          const Spacer(),
          _buildMainButton("Konfirmasi & Hubungi", () {
            // Kita satukan nama motor + tipenya biar rapi di histori tengah beranda
            String infoKendaraan = _namaKendaraanController.text;
            if (_tipeKendaraanController.text.isNotEmpty) {
              infoKendaraan += " (${_tipeKendaraanController.text})";
            }

            Map<String, String> dataBooking = {
  "type": "manggil",

  "title": "Mekanik Mas Aji",
  "subtitle": infoKendaraan,
  "status": "lihat detail",

  "nama": _namaController.text,
  "lokasi": _lokasiController.text,
  "telepon": _hpController.text,
  "keluhan": _keluhanController.text,
};
            Navigator.pop(context, dataBooking); 
          }),
          const SizedBox(height: 12),
        ],
      ),
    );
  }

  // --- HELPER WIDGETS ---
  Widget _buildProgressIndicator(int current, int total) {
    return Row(
      children: [
        Text("Langkah $current dari $total", style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.red)),
        const SizedBox(width: 10),
        Expanded(
          child: LinearProgressIndicator(
            value: current / total,
            backgroundColor: Colors.red.shade50,
            color: Colors.red,
            minHeight: 8,
          ),
        ),
      ],
    );
  }

  Widget _inputLabel(String label) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8, left: 4),
      child: Text(label, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
    );
  }

  Widget _customTextField(String hint, IconData icon, TextEditingController controller, {int maxLines = 1, TextInputType keyboardType = TextInputType.text}) {
    return TextField(
      controller: controller,
      maxLines: maxLines,
      keyboardType: keyboardType,
      decoration: InputDecoration(
        hintText: hint,
        prefixIcon: Icon(icon, color: Colors.red),
        filled: true,
        fillColor: Colors.grey.shade50,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(15), borderSide: BorderSide.none),
        contentPadding: const EdgeInsets.all(18),
      ),
    );
  }

  Widget _buildMainButton(String text, VoidCallback onPressed) {
    return SizedBox(
      width: double.infinity,
      height: 60,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.red,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
          elevation: 0,
        ),
        child: Text(text, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white)),
      ),
    );
  }

  Widget _mekanikDetailRow(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, size: 20, color: Colors.red),
        const SizedBox(width: 12),
        Expanded(child: Text(text, style: const TextStyle(fontSize: 14), maxLines: 2, overflow: TextOverflow.ellipsis)),
      ],
    );
  }
}