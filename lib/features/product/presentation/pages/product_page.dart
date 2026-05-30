import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../cubit/product_cubit.dart';
import '../cubit/product_state.dart';

class ProductPage extends StatelessWidget {
  const ProductPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Katalog BLOC UTD'),
        actions: [
          // 1. TAMBAHAN UTAMA: TOMBOL UNTUK KE HALAMAN INTEGRASI NATIVE KOTLIN (MODUL 9)
          IconButton(
            icon: const Icon(Icons.android, color: Colors.green, size: 28),
            tooltip: 'Integrasi Native Kotlin',
            onPressed: () {
              context.push('/native'); // Navigasi ke halaman Native Kotlin!
            },
          ),
          // 2. TOMBOL BINTANG UNTUK MODUL 10 (ANIMASI)
          IconButton(
            icon: const Icon(Icons.star_purple500, color: Colors.orange, size: 30),
            tooltip: 'Halaman Animasi',
            onPressed: () {
              context.push('/animation'); // Navigasi ke halaman animasi Modul 10!
            },
          ),
          // 3. TOMBOL CHECKLIST UNTUK TODO PAGE (MODUL 6)
          IconButton(
            icon: const Icon(Icons.checklist),
            tooltip: 'Catatan Reaktif',
            onPressed: () {
              context.push('/todo'); 
            },
          ),
          // 4. TOMBOL PROFILE
          IconButton(
            icon: const Icon(Icons.person),
            tooltip: 'Profil',
            onPressed: () {
              context.push('/profile');
            },
          ),
          // 5. TOMBOL SYNC
          IconButton(
            icon: const Icon(Icons.sync),
            tooltip: 'Pengaturan Background Sync',
            onPressed: () {
              context.push('/sync'); 
            },
          ),
        ],
      ),
      // KEAJAIBAN BLOC BUILDER DIMULAI DI SINI
      body: BlocBuilder<ProductCubit, ProductState>(
        builder: (context, state) {
          // 1. JIKA STATE = LOADING (Tampilkan indikator putar)
          if (state is ProductLoading) {
            return const Center(child: CircularProgressIndicator());
          } 
          // 2. JIKA STATE = ERROR (Tampilkan pesan error)
          else if (state is ProductError) {
            return Center(
              child: Text(state.message, style: const TextStyle(color: Colors.red)),
            );
          } 
          // 3. JIKA STATE = SUKSES (Tampilkan ListView)
          else if (state is ProductLoaded) {
            final products = state.products; // Keluarkan data dari kotaknya!
            return ListView.builder(
              itemCount: products.length,
              itemBuilder: (context, index) {
                final item = products[index];
                return Card(
                  margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: ListTile(
                    // Kita gunakan Image.network untuk me-load gambar URL
                    leading: Image.network(
                      item.image,
                      width: 50,
                      height: 50,
                      fit: BoxFit.cover,
                      // Jika gambar gagal dimuat (misal link rusak), tampilkan ikon error
                      errorBuilder: (context, error, stackTrace) => const Icon(Icons.error),
                    ),
                    title: Text(
                      item.name,
                      maxLines: 1, // Agar judul panjang dipotong
                      overflow: TextOverflow.ellipsis, 
                    ),
                    subtitle: Text('ID: ${item.id}'),
                    trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                    onTap: () {
                      context.push('/detail/${item.id}');
                    },
                  ),
                );
              },
            );
          }
          // Fallback (jika state tidak dikenali)
          return const SizedBox.shrink();
        },
      ),
      // FLOATING ACTION BUTTON
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          context.push('/crypto'); // Pindah ke halaman crypto!
        },
        icon: const Icon(Icons.show_chart),
        label: const Text('Live Crypto'),
        backgroundColor: Colors.orange,
      ),
    );
  }
}