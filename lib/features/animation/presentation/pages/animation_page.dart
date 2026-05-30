import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class AnimationPage extends StatefulWidget {
  const AnimationPage({super.key});

  @override
  State<AnimationPage> createState() => _AnimationPageState();
}

class _AnimationPageState extends State<AnimationPage> with TickerProviderStateMixin {
  late AnimationController _spinController;
  late AnimationController _lottieController;

  @override
  void initState() {
    super.initState();
    
    // Inisialisasi controller Bintang
    _spinController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat();

    // Inisialisasi controller Lottie
    _lottieController = AnimationController(vsync: this);
  }

  @override
  void dispose() {
    _spinController.dispose();
    _lottieController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Advanced Animations')),
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                "Explicit Animation (Putaran Tanpa Henti):", 
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 20),
              
              AnimatedBuilder(
                animation: _spinController,
                builder: (context, child) {
                  return Transform.rotate(
                    angle: _spinController.value * 6.2831853,
                    child: child,
                  );
                },
                child: const Icon(Icons.star, size: 100, color: Colors.orange),
              ),
              
              const SizedBox(height: 30),
              const Divider(),
              const SizedBox(height: 30),
              
              const Text(
                "Lottie Integration (Animasi Desainer):", 
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              const Text(
                "👉 TUGAS MANDIRI 2: Geser jari ke KANAN / KIRI\ndi dalam kotak abu-abu untuk memutar manual",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 12, color: Colors.blue, fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 15),
              
              // --- PERBAIKAN TUGAS MANDIRI 2: GESTURE DETECTOR DENGAN SETSTATE ---
              GestureDetector(
                behavior: HitTestBehavior.opaque, // Membuat seluruh area kotak sensitif sentuhan
                onPanUpdate: (details) {
                  // Wajib menggunakan setState agar layar langsung merespon gerakan jari secara realtime
                  setState(() {
                    // details.delta.dx adalah jarak pergeseran jari kamu di layar
                    // Dibagi 200 artinya sejauh 200 pixel geseran jari akan memutar 100% animasi
                    double newValue = _lottieController.value + (details.delta.dx / 200);
                    
                    // Mengunci nilai agar tetap di antara 0.0 sampai 1.0 sesuai modul
                    _lottieController.value = newValue.clamp(0.0, 1.0);
                  });
                },
                child: Container(
                  width: 220,
                  height: 220,
                  decoration: BoxDecoration(
                    color: Colors.grey[200], // Background abu-abu sebagai penanda area geser jari
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: Colors.grey[400]!, width: 1.5),
                  ),
                  alignment: Alignment.center,
                  child: Lottie.network(
                    'https://assets2.lottiefiles.com/packages/lf20_jbrw3hcz.json',
                    width: 180,
                    height: 180,
                    controller: _lottieController,
                    onLoaded: (composition) {
                      _lottieController.duration = composition.duration;
                    },
                  ),
                ),
              ),
              
              const SizedBox(height: 25),
              const Text(
                "👉 TUGAS MANDIRI 1: Kendali Tombol Waktu",
                style: TextStyle(fontSize: 12, color: Colors.grey, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Tombol Utama (Maju)
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.teal, 
                      foregroundColor: Colors.white,
                    ),
                    onPressed: () {
                      _lottieController.reset();
                      _lottieController.forward();
                    },
                    child: const Text("Mainkan Animasi"),
                  ),
                  
                  const SizedBox(width: 10),
                  
                  // Tombol Merah Reverse
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red, 
                      foregroundColor: Colors.white,
                    ),
                    onPressed: () {
                      _lottieController.reverse();
                    },
                    child: const Text("Reverse Animasi"),
                  ),
                ],
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}