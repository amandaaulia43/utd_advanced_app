import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart'; // Tambahan wajib untuk menggunakan fungsi compute()
import 'package:web_socket_channel/web_socket_channel.dart';
import 'dart:convert'; // Untuk fungsi jsonDecode

class CryptoPage extends StatefulWidget {
  const CryptoPage({super.key});

  @override
  State<CryptoPage> createState() => _CryptoPageState();
}

class _CryptoPageState extends State<CryptoPage> {
  // 1. Siapkan variabel untuk menampung koneksi telepon (WebSocket)
  late WebSocketChannel _channel;
  
  // 2. Variabel untuk Tugas Mandiri 2 (Logika Warna Naik/Turun)
  double _previousPrice = 0.0; 
  Color _priceColor = Colors.green; 

  @override
  void initState() {
    super.initState();
    // Hubungkan telepon ke Server CoinCap saat halaman dibuka!
    _channel = WebSocketChannel.connect(
      Uri.parse('wss://ws.coincap.io/prices?assets=bitcoin'),
    );
  }

  @override
  void dispose() {
    // WAJIB! Tutup telepon saat halaman ditinggalkan
    _channel.sink.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Live Harga Bitcoin'),
        backgroundColor: Colors.orange.shade800,
      ),
      // StreamBuilder untuk rebuild UI tiap ada data masuk
      body: StreamBuilder(
        stream: _channel.stream,
        builder: (context, snapshot) {
          // Jika masih loading koneksi atau data belum mengalir
          if (snapshot.connectionState == ConnectionState.waiting || !snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }
          // Jika terjadi error
          if (snapshot.hasError) {
            return const Center(child: Text('Koneksi Terputus!'));
          }

          // Ambil dan parse datanya
          final String dataString = snapshot.data as String;
          final Map<String, dynamic> dataJson = jsonDecode(dataString);
          
          final String currentPriceString = dataJson['bitcoin'] ?? '0.00';
          
          // --- LOGIKA TUGAS MANDIRI 2 DIMULAI ---
          // Ubah string harga menjadi tipe double agar bisa dibandingkan
          final double currentPrice = double.tryParse(currentPriceString) ?? 0.0;

          // Jika harga sebelumnya tidak nol (bukan data pertama kali masuk)
          if (_previousPrice != 0.0) {
            if (currentPrice > _previousPrice) {
              _priceColor = Colors.green; // Harga Naik -> Hijau
            } else if (currentPrice < _previousPrice) {
              _priceColor = Colors.red;   // Harga Turun -> Merah
            }
          }
          
          // Simpan harga saat ini ke variabel 'harga sebelumnya' untuk detik berikutnya
          _previousPrice = currentPrice;
          // --- LOGIKA TUGAS MANDIRI 2 SELESAI ---

          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.currency_bitcoin, size: 100, color: Colors.orange),
                const SizedBox(height: 20),
                const Text('Harga BTC/USD Saat Ini:', style: TextStyle(fontSize: 18)),
                
                // Teks harga dengan warna yang dinamis
                Text(
                  '\$ $currentPriceString',
                  style: TextStyle(
                    fontSize: 40, 
                    fontWeight: FontWeight.bold, 
                    color: _priceColor, // Warna akan berubah sesuai logika di atas
                  ),
                ),
                
                const SizedBox(height: 40),
                
                // Indikator loading
                const CircularProgressIndicator(),
                const SizedBox(height: 20),
                
                // Tombol Merah
                ElevatedButton(
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                  onPressed: () {
                    print("Mulai menghitung di Main Thread...");
                    int hasil = 0;
                    for (int i = 0; i < 4000000000; i++) {
                      hasil += i;
                    }
                    print("Selesai! Hasilnya: $hasil");
                  },
                  child: const Text('Siksa Main Thread (Layar Macet!)', style: TextStyle(color: Colors.white)),
                ),
                
                const SizedBox(height: 10),
                
                // Tombol Hijau
                ElevatedButton(
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
                  onPressed: () async {
                    print("Mulai menghitung di Isolate...");
                    int hasil = await compute(tugasMenghitungBerat, 4000000000);
                    print("Selesai dari Isolate! Hasilnya: $hasil");
                  },
                  child: const Text('Gunakan Isolate (Layar Tetap Lancar)', style: TextStyle(color: Colors.white)),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

// FUNGSI INI HARUS BERADA DI LUAR CLASS (TOP-LEVEL FUNCTION)
int tugasMenghitungBerat(int jumlahLooping) {
  int hasil = 0;
  for (int i = 0; i < jumlahLooping; i++) {
    hasil += i;
  }
  return hasil;
}