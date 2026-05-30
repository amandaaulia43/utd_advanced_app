import 'package:flutter/material.dart'; // [cite: 126]
import 'package:workmanager/workmanager.dart'; // [cite: 127]
import 'package:shared_preferences/shared_preferences.dart'; // [cite: 128]
import '../../../../main.dart'; // Import const syncTask dari main.dart [cite: 129]

class BackgroundSyncPage extends StatefulWidget { // [cite: 130]
  const BackgroundSyncPage({super.key});

  @override
  State<BackgroundSyncPage> createState() => _BackgroundSyncPageState(); // [cite: 133]
}

class _BackgroundSyncPageState extends State<BackgroundSyncPage> { // [cite: 134]
  String _lastSyncInfo = "Belum pernah sinkronisasi"; // [cite: 134]

  @override
  void initState() { // [cite: 136]
    super.initState(); // [cite: 138]
    _cekWaktuSyncTerakhir(); // [cite: 139]
  }

  // Fungsi untuk membaca hardisk HP (SharedPreferences) [cite: 140]
  Future<void> _cekWaktuSyncTerakhir() async { // [cite: 141]
    final prefs = await SharedPreferences.getInstance(); // [cite: 143]
    setState(() { // [cite: 144]
      _lastSyncInfo = prefs.getString("last_sync_time") ?? "Belum pernah sinkronisasi"; // [cite: 145]
    });
  }

  // Fungsi untuk Mendaftar Tugas Rutin (Mandat ke OS) [cite: 147]
  void _mulaiSinkronisasiRutin() { // [cite: 148]
    Workmanager().registerPeriodicTask( // [cite: 149]
      "unique_id_sync_01", // ID unik tugas ini [cite: 151]
      syncTask, // Nama tugas yang akan dicocokkan di dispatcher [cite: 152]
      frequency: const Duration(minutes: 15), // Minimal 15 Menit (Aturan Android) [cite: 153]
      constraints: Constraints( // [cite: 154]
        networkType: NetworkType.connected, // Hanya jalan jika ada internet [cite: 156]
        requiresBatteryNotLow: true, // Jangan jalan jika baterai lemah (merah) [cite: 157]
      ),
    );
    
    ScaffoldMessenger.of(context).showSnackBar( // [cite: 158]
      const SnackBar(content: Text("Auto-Sync Aktif! Tugas berjalan 15 menit lagi.")), // [cite: 159]
    );
  }

  // Fungsi untuk Membatalkan Tugas [cite: 162]
  void _hentikanSinkronisasi() { // [cite: 163]
    Workmanager().cancelByUniqueName("unique_id_sync_01"); // [cite: 164]
    
    ScaffoldMessenger.of(context).showSnackBar( // [cite: 165]
      const SnackBar(content: Text("Auto-Sync Dibatalkan!")), // [cite: 166]
    );
  }

  @override
  Widget build(BuildContext context) { // [cite: 170]
    return Scaffold( // [cite: 171]
      appBar: AppBar(title: const Text('Pengaturan Background')), // [cite: 172]
      body: Center( // [cite: 173]
        child: Padding( // [cite: 174]
          padding: const EdgeInsets.all(20.0), // [cite: 175]
          child: Column( // [cite: 176]
            mainAxisAlignment: MainAxisAlignment.center, // [cite: 177]
            children: [
              const Icon(Icons.cloud_sync, size: 80, color: Colors.blueGrey), // [cite: 179]
              const SizedBox(height: 20), // [cite: 180]
              const Text(
                "Terakhir Dikerjakan Oleh Latar Belakang:", // [cite: 181]
                style: TextStyle(fontSize: 14, color: Colors.grey), // [cite: 182]
              ),
              const SizedBox(height: 8), // [cite: 183]
              
              // Menampilkan waktu dari SharedPreferences [cite: 184]
              Text( // [cite: 185]
                _lastSyncInfo, // [cite: 187]
                textAlign: TextAlign.center, // [cite: 188]
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.teal), // [cite: 189]
              ),
              const SizedBox(height: 40), // [cite: 190]
              
              Row( // [cite: 191]
                mainAxisAlignment: MainAxisAlignment.spaceEvenly, // [cite: 192]
                children: [
                  ElevatedButton.icon( // [cite: 194]
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.teal, // [cite: 195]
                      foregroundColor: Colors.white, // [cite: 196]
                    ),
                    onPressed: _mulaiSinkronisasiRutin, // [cite: 198]
                    icon: const Icon(Icons.play_arrow), // [cite: 199]
                    label: const Text('Mulai Auto-Sync'), // [cite: 200]
                  ),
                  ElevatedButton.icon( // [cite: 201]
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red, // [cite: 202]
                      foregroundColor: Colors.white, // [cite: 203]
                    ),
                    onPressed: _hentikanSinkronisasi, // [cite: 204]
                    icon: const Icon(Icons.stop), // [cite: 205]
                    label: const Text('Matikan'), // [cite: 208]
                  ),
                ],
              ),
              const SizedBox(height: 20), // [cite: 212]
              
              // Tombol untuk memuat ulang UI membaca data terbaru [cite: 213]
              TextButton.icon( // [cite: 213]
                onPressed: _cekWaktuSyncTerakhir, // [cite: 214]
                icon: const Icon(Icons.refresh), // [cite: 215]
                label: const Text('Refresh Tampilan Data'), // [cite: 216]
              ),
            ],
          ),
        ),
      ),
    );
  }
}