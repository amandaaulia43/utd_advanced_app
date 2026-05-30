import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/di/injection.dart'; // Import pelayan
import '../../domain/product_service.dart'; // Import service
import '../../domain/product_model.dart'; // Import model untuk FutureBuilder

class DetailPage extends StatelessWidget {
  final String productid;

  // Halaman ini menerima productid dari AppRouter sebelumnya
  const DetailPage({super.key, required this.productid});

  @override
  Widget build(BuildContext context) {
    // Kita minta service ke Pelayan (locator)
    final service = locator<ProductService>();

    return Scaffold(
      appBar: AppBar(title: const Text('Detail Produk')),
      // KITA GUNAKAN FUTUREBUILDER KARENA DATANYA DIAMBIL DARI INTERNET
      body: FutureBuilder<Product?>(
        // future: ini adalah fungsi asinkron yang sedang kita tunggu hasilnya
        future: service.fetchProductDetail(productid),
        builder: (context, snapshot) {
          
          // 1. JIKA MASIH LOADING (Menunggu balasan dari server)
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          // 2. JIKA TERJADI ERROR (Misal internet mati)
          if (snapshot.hasError) {
            return Center(child: Text('Terjadi kesalahan: ${snapshot.error}'));
          }

          // 3. JIKA DATA KOSONG (ID tidak ditemukan di server)
          if (!snapshot.hasData || snapshot.data == null) {
            return const Center(child: Text('Maaf, produk tidak ditemukan!'));
          }

          // 4. JIKA SUKSES (Data berhasil didapatkan)
          final product = snapshot.data!; // Kita keluarkan data produk dari snapshot

          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Menampilkan gambar dari internet
                Image.network(
                  product.image,
                  height: 200,
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stackTrace) => const Icon(Icons.error, size: 100),
                ),
                const SizedBox(height: 20),
                Text('ID Produk: ${product.id}', style: const TextStyle(fontSize: 16)),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
                  child: Text(
                    product.name, 
                    style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                    textAlign: TextAlign.center,
                  ),
                ),
                const SizedBox(height: 20),
                ElevatedButton(
                  onPressed: () => context.pop(),
                  child: const Text('Kembali'),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}