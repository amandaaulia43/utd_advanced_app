import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart'; // Wajib diimport untuk fungsi context.go

class NativePage extends StatefulWidget {
  const NativePage({super.key});

  @override
  State<NativePage> createState() => _NativePageState();
}

class _NativePageState extends State<NativePage> {
  static const platform = MethodChannel('utd.ac.id/native_jembatan');
  
  String _batteryLevel = 'Baterai belum dicek.';

  Future<void> _getBatteryLevel() async {
    String batteryLevel;
    try {
      final int result = await platform.invokeMethod('getBatteryLevel');
      batteryLevel = 'Sisa Baterai Anda: $result %';
    } on PlatformException catch (e) {
      batteryLevel = "Gagal membaca baterai: '${e.message}'.";
    }

    setState(() {
      _batteryLevel = batteryLevel;
    });
  }

  Future<void> _showNativeToast() async {
    try {
      await platform.invokeMethod('showToast', {
        "pesan": "Amanda Aulia Nurani - 20123043"
      });
    } on PlatformException catch (e) {
      debugPrint("Gagal Toast: ${e.message}");
    }
  }

  Future<void> _showNativeDialog() async {
    try {
      await platform.invokeMethod('showNativeDialog', {
        "judul": "Peringatan Native",
        "pesan": "Ini adalah Real Android Dialog, bukan buatan Flutter!"
      });
    } on PlatformException catch (e) {
      debugPrint("Gagal Dialog: ${e.message}");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Integrasi Native Kotlin')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(_batteryLevel, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: _getBatteryLevel,
              child: const Text('Cek Baterai (Via Kotlin)'),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.teal),
              onPressed: _showNativeToast,
              child: const Text('Munculkan Native Toast', style: TextStyle(color: Colors.white)),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.orange),
              onPressed: _showNativeDialog,
              child: const Text('Munculkan Native Dialog', style: TextStyle(color: Colors.white)),
            ),
            
            const SizedBox(height: 40), // Jarak agak jauh ke bawah
            
            // --- TOMBOL BARU UNTUK BUKA MODUL 9 ---
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blueGrey,
                foregroundColor: Colors.white,
              ),
              onPressed: () => context.go('/sync'), // Perintah pindah ke halaman Modul 9
              icon: const Icon(Icons.sync_lock),
              label: const Text('Pengaturan Background (Modul 9)'),
            ),
            
            const SizedBox(height: 10),

            // TOMBOL UNTUK KEMBALI KE KATALOG
            TextButton.icon(
              onPressed: () => context.go('/'), // Perintah pindah ke halaman utama katalog
              icon: const Icon(Icons.shopping_bag, color: Colors.grey),
              label: const Text('Kembali ke Katalog Produk', style: TextStyle(color: Colors.grey)),
            ),
          ],
        ),
      ),
    );
  }
}