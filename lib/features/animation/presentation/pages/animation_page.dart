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
            
            const SizedBox(height: 50),
            const Divider(),
            const SizedBox(height: 50),
            
            const Text(
              "Lottie Integration (Animasi Desainer):", 
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            
            // --- KODE LOTTIE DARI TEMAN KAMU ---
            Lottie.network(
              'https://assets2.lottiefiles.com/packages/lf20_jbrw3hcz.json',
              width: 180,
              height: 180,
              controller: _lottieController,
              onLoaded: (composition) {
                _lottieController.duration = composition.duration;
              },
            ),
            
            const SizedBox(height: 20),
            
            // Tombol bawaan modul
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.teal, 
                foregroundColor: Colors.white,
              ),
              onPressed: () {
                _lottieController.reset();
                _lottieController.forward();
              },
              child: const Text("Mainkan Animasi Ceklis"),
            ),
          ],
        ),
      ),
    );
  }
}